def test_sql_injection(client):
    client.post("/tasks", json={"title": "Configurer la CI"})
    client.post("/tasks", json={"title": "Déployer en production"})

    response = client.get(
        "/tasks/search",
        query_string={"q": "' OR '1'='1"},
    )

    assert response.status_code == 200
    assert response.get_json() == []


def test_unsafe_yaml_import(client):
    payload = '!!python/object/apply:os.system [""]'

    response = client.post(
        "/tasks/import",
        data=payload,
        content_type="application/x-yaml",
    )

    assert response.status_code == 400
    assert client.get("/tasks").get_json() == []

def test_secure_server_configuration(monkeypatch):
    import runpy

    from flask import Flask

    settings = {}

    def fake_run(self, **kwargs):
        settings.update(kwargs)

    monkeypatch.setattr(Flask, "run", fake_run)

    runpy.run_path("wsgi.py", run_name="__main__")

    assert settings.get("debug") is False
    assert settings.get("host") == "127.0.0.1"

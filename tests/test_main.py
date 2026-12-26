from template.main import greeting


def test_greeting() -> None:
    assert greeting("world") == "hello world"

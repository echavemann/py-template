import logging

logger = logging.getLogger(__name__)


def greeting(name: str) -> str:
    return f"hello {name}"


def main() -> None:
    logging.basicConfig(level=logging.INFO, format="%(levelname)s: %(message)s")
    logger.info(greeting("world"))

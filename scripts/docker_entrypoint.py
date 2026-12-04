"""Persist the Compose proxy token before starting Free Claude Code."""

import os
import sys

from free_claude_code.config.env_files import ANTHROPIC_AUTH_TOKEN_ENV
from free_claude_code.config.loader import ManagedConfigStore


def main() -> None:
    token = os.environ.get("FCC_PROXY_TOKEN")
    if token:
        store = ManagedConfigStore()
        store.initialize()
        snapshot = store.read()
        if snapshot.managed.get(ANTHROPIC_AUTH_TOKEN_ENV) != token:
            config = dict(snapshot.managed)
            config[ANTHROPIC_AUTH_TOKEN_ENV] = token
            store.commit(config, expected=snapshot)

    command, *args = sys.argv[1:]
    os.execvp(command, [command, *args])


if __name__ == "__main__":
    main()

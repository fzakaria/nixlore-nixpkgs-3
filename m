From: "chipshort" <chipshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Mon, 14 Dec 2026 10:00:48 +0000
Message-ID: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260
X-GitHub-Login: chipshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214100048.wUIH-7IBeUttmPtn8ZvtCvzBxg0aKwQ0mHkniFPEvpc@z>

## Description

Enable `MUSE_MODULE_NETWORK_WEBSOCKET` and add `qt6.qtwebsockets`, so the plugin WebSocket API (`MuseApi.Websocket`) is available, as it is in upstream's release builds. The code comment explains why.

## Things done

- [x] Built on x86_64-linux
- [x] Ran `nixpkgs-review`: 1 package built (`musescore`), no failures
- [x] Tested basic functionality: the [mcp-musescore](https://github.com/ghchen99/mcp-musescore) bridge connects and registers a score; its test suite passes (`91 passed, 1 xfailed`)
- [x] Follows the [automation/AI policy]

Not tested: aarch64-linux, aarch64-darwin.

## AI assistance disclosure

Prepared with the help of an AI coding agent: **OpenCode**, model **DeepSeek V4.1 Flash**. This is recorded in the commit's `Assisted-by:` trailer. The submitter reviewed the change and is responsible for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602260
base-commit: 450337b8588b8250de764160766b2081aae7b34d

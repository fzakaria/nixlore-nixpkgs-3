From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant-custom-components.hcl_lighting: 0.9.3 -> 0.9.4
Date: Thu, 24 Dec 2026 12:50:53 +0000
Message-ID: <606895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606895
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `home-assistant-custom-components.hcl_lighting` to 0.9.4, which adds the runtime compatibility shim for Home Assistant 2026.11+ changed `RestoreStateData` / `ConfigEntry.runtime_data` behavior.

The upstream test suite still has 10 tests asserting the old HA behavior; those are deselected with a comment, while the remaining 610 tests pass.

## Things done

- [x] Built and tested on `x86_64-linux` (610 passed, 1 skipped, 12 deselected).

AI assistance: the change was prepared with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606895
base-commit: 551bc5370b6ba443532eee0693acac334e776691

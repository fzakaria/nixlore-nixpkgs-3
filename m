From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.8.4
Date: Thu, 24 Dec 2026 12:48:47 +0000
Message-ID: <606894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606894
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `home-assistant-custom-components.icloud3`, the iCloud device tracker integration for Home Assistant.

This is a resubmission of #582910, which was closed while waiting for an upstream release. iCloud3 3.8.0 fixed the options-flow `AttributeError` that required the previous patch, so 3.8.4 builds without patches.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy); AI assistance is disclosed here and in the commit trailer.
- [x] Built on `x86_64-linux`; manifest check and import check pass.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606894
base-commit: 551bc5370b6ba443532eee0693acac334e776691

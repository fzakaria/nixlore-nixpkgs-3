From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?LibreOffice_doesn=E2=80=99t_see_installed_Aspell_dictionaries?=
Date: Sun, 29 Oct 2017 09:03:34 +0000
Message-ID: <30920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30920
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installed Aspell dictionaries are not visible in LibreOffice, in spite of https://github.com/NixOS/nixpkgs/pull/30234 and https://github.com/NixOS/nixpkgs/issues/28815.

/cc @deedrah @bjornfor @FRidh 

### Steps to reproduce

1. Use the current `nixos-unstable`.
1. Install `[ libreoffice aspell aspellDicts.de ]`.
1. Run `swriter`.
1. Go to Tools → Spelling and grammar → Text language
1. The list is empty, while it should at least contain `de_DE`.

## Technical details

* System: 66b63d2f5a442d642ac2b226d71b4f97bafce5c8
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30920

From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Mon, 21 Dec 2015 11:22:40 +0000
Message-ID: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`proc-sys-fs-binfmt_misc.mount` was already in the list — adding this service makes it easy to configure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11860
base-commit: 397a0db028116a17036ff78f7b4aa8f020f42405

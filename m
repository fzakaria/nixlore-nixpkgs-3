From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/containers: explicitly load kernel modules for networking
Date: Sat, 05 Oct 2019 10:26:42 +0000
Message-ID: <70447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70447
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List all modules that *may* be required depending on individual container
configurations; don't expect that further modules can be loaded after boot.

Fixes https://github.com/NixOS/nixpkgs/issues/38676

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70447
base-commit: 76aaffa40c1946015a1bbee0b2a46ffd9a42bdeb

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wine: add 64 bit build and module
Date: Tue, 28 Apr 2015 07:30:17 +0000
Message-ID: <7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7604
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a nixos module at `config.programs.wine`, where the release
channel (stable/unstable) and the build (32/64/wow) can be selected.

cc @abbradar @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7604
base-commit: f550eb7fdea5dd4e3183ce92c4ae993a3352ac48

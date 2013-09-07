From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] recursive-pth-loader: build sitecustomize.pyc
Date: Sat, 07 Sep 2013 00:54:02 +0000
Message-ID: <936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/936
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this file is not created at build time, then python (when run as root) will
create it at run time and mess up the consistency of the nix store.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/936
base-commit: 138c42b5e3c32197981b0d5331703ea6088f981c

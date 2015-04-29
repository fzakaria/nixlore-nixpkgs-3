From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos.libvirtd: Remove `--verbose` argument
Date: Wed, 29 Apr 2015 15:18:34 +0000
Message-ID: <7630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7630
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise libvirtd sends too much output to the systemd journal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7630
base-commit: 182acabbae644182ee6dafc9779e63abd7991f8c

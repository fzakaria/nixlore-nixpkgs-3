From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ucspi-tcp broken
Date: Sun, 02 Jul 2017 20:11:32 +0000
Message-ID: <27063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27063
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ucspi-tcp is broken in the current master and nixos-17.03.
The bug was introduced by f4b4edc290377a402ad949c6c178785bebd6efe8

### Steps to reproduce

nix-shell -p ucspi-tcp on current master or 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27063

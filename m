From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Sun, 01 Mar 2020 20:14:59 +0000
Message-ID: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems desired by multiple people.  Let's work out how to do this, starting with this prototype.  See the commit messages.

`settings` RFC for reference: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81460
base-commit: ec159b40a0825bc2069449d2a0b4a712d57d5eb0

From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: release.nix breaks option example values in options.json
Date: Sat, 20 Oct 2018 13:26:09 +0000
Message-ID: <48745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48745
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The example options shown on https://nixos.org/nixos/options.html and generated in
https://github.com/NixOS/nixos-homepage/blob/master/Makefile#L233-L235
are sometimes invalid nix.

### Steps to reproduce

See the example config from
https://nixos.org/nixos/options.html#samba.share
and compare to the original nix expression.
The quotes for the left hand side are missing.
Indentation and newlines would also be nice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48745

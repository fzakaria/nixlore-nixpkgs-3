From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvisual for darwin blocks nixpkgs-unstable
Date: Fri, 21 Jun 2019 13:02:21 +0000
Message-ID: <63617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63617
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `libvisual` build is failing, and seems to block the nixpkgs-unstable channel.
https://hydra.nixos.org/build/95015893

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63617

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: msgpack and msgpack-python collision on 18.09
Date: Tue, 23 Oct 2018 08:46:57 +0000
Message-ID: <48864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

msgpack-python was renamed to msgpack, but the rename isn't handled properly in release-18.09 yet.

### Steps to reproduce

See https://stackoverflow.com/questions/52941074/in-nixos-how-can-i-resolve-a-collision

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48864

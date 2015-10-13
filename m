From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust package(s) not usable
Date: Tue, 13 Oct 2015 16:17:11 +0000
Message-ID: <10378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10378
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of
- rustUnstable
- rustStable
- rustCargoPlatform
- rustPlatform

fail with
```
error: cannot coerce a set to a string, at /nix/store/aaj1k56gqaqr8dlmgfahxbs7l3953g29-nixos-16.03pre69762.e916273/nixos/pkgs/build-support/trivial-builders.nix:10:14
```
when calling them with `nix-shell -p <pkg>`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10378

From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.tagsoup doesn't include `tagsoup` binary
Date: Tue, 05 Feb 2019 10:40:05 +0000
Message-ID: <55268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55268
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tagsoup [readme](https://github.com/ndmitchell/tagsoup#using-the-tagsoup-program) mention `tagsoup` binary ready made for running.

But when I try to run it, the binary is not found.

### Steps to reproduce

```
$ nix-shell -p haskellPackages.tagsoup

[nix-shell]$ tagsoup
tagsoup: command not found
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166987.bc41317e243"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55268

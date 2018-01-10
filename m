From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: taskwarrior shell tab complete doesnt work anymore
Date: Wed, 10 Jan 2018 15:31:19 +0000
Message-ID: <33704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33704
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`task a<tab>` does not work as expected

### Steps to reproduce

Install taskwarrior from unstable channel and try to tab-complete:
```
nix-shell -p taskwarrior
task a<tab>
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.12, NixOS, 18.03pre124947.33a4de2941d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124947.33a4de2941d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33704

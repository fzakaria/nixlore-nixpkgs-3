From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Specified group 'render' unknown
Date: Wed, 15 Aug 2018 16:07:55 +0000
Message-ID: <45071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45071
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In journalctl, I see:
```
systemd-udevd[7440]: Specified group 'render' unknown
```
Same error for "kvm".

It doesn't seem to have any other effect, but it's just sloppy. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.57, NixOS, 18.03.git.5b8a24a (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45071

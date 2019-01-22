From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ProtonMail Desktop-Bridge 1.1.0 segmentation fault
Date: Tue, 22 Jan 2019 08:03:51 +0000
Message-ID: <54457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54457
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't open ProtonMail Bridge 1.1.0 for the last couple of days because of segmentation fault. It worked before, presumably with the previous version of Desktop-Bridge

### Steps to reproduce

- Open terminal
- type `Desktop-Bridge`

I get the output message in the terminal :
```
DEBU[0000] main init                                     goroutine=1 pid=3850 pkg=init
INFO[0003] init error: <nil>                             goroutine=1 pid=3850 pkg=init
[1]    3850 segmentation fault  Desktop-Bridge
```
I can run the command line client by typing `Desktop-Bridge --cli`, and then it works, so the problem is with GUI I'd guess. I use i3 with XFCE4 if it helps.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.56507df (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54457

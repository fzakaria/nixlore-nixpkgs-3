From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom don't see branch of new git repo
Date: Thu, 09 May 2019 14:17:11 +0000
Message-ID: <61189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cc @ysndr  @NeQuissimus 

### Steps to reproduce

0. open Atom editor in a directory
1. open git panel by clicking on the bottom right
2. initialize repo using Atom
3. Atom sais "Not on branch"

![Screenshot from 2019-05-09 16-12-48](https://user-images.githubusercontent.com/91113/57460401-538cfe80-7275-11e9-84ed-80faaf3baae8.png)

But git on CLI sais:

```
$ git status
On branch master
```

Restart of Atom don't helps.

Even when i init the repo on CLI, Atom sees no branches! (not a problem in order repos)

It's normal after the first commit using CLI.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172496.3e7300cf049 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172496.3e7300cf049, nixos-hardware, nixos-unstable-19.09pre178795.2ec5e9595be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61189

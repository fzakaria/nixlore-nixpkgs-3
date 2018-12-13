From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libc is broken
Date: Thu, 13 Dec 2018 11:45:39 +0000
Message-ID: <51939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51939
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I thought the segfaults for Google Chrome (Related issue: https://github.com/NixOS/nixpkgs/issues/51870) were an isolated incident, but it happens on more systems; even systems not running any desktop manager. 

@dtzWill said something about this operating system not having various libc patches and being behind a release.


> qemu-system-x86[20107]: segfault at 0 ip 00007f226320a0db sp 00007f20e7381e58 error 4 in libc-2.27.so[7f22630b6000+1aa000]

### Steps to reproduce
???

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.git.4f3446f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1023.06fb0253afa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51939

From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security: Intel Microarchitectural Data Sampling aka Zombieload
Date: Thu, 16 May 2019 19:22:59 +0000
Message-ID: <61599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61599
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A new vulnerability was discovered in Intel processors, requiring a kernel update.
https://www.intel.com/content/www/us/en/architecture-and-technology/mds.html
https://www.kernel.org/doc/html/latest/admin-guide/hw-vuln/mds.html
http://lkml.iu.edu/hypermail/linux/kernel/1905.1/05371.html

### Steps to reproduce

`uname -a`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.43, NixOS, 19.09pre179853.bc9df0f6611 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre179853.bc9df0f6611"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61599

From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [lvmthin] Cannot read thin-pool target version
Date: Sun, 16 Aug 2015 23:44:22 +0000
Message-ID: <9288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9288
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to create a [thinly provisioned LVM volume](https://lxadm.wordpress.com/2012/10/17/lvm-thin-provisioning/) on `nixos-unstable` (don't have a 14.12 installation right now so I can't test it) gives the following error:-

```
  Cannot read thin-pool target version.
  thin-pool: Required device-mapper target(s) not detected in your kernel
  Run `lvconvert --help' for more information.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9288

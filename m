From: "mfine" <mfine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't Boot LiveCD ISO from USB
Date: Thu, 04 Aug 2016 01:01:07 +0000
Message-ID: <17496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17496
X-GitHub-Login: mfine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![img_4819](https://cloud.githubusercontent.com/assets/60851/17386853/5999ce5e-59a3-11e6-82b3-3ee5a909b233.JPG)

![img_4821](https://cloud.githubusercontent.com/assets/60851/17386964/21f1fb42-59a4-11e6-842b-332a8c1451f9.JPG)

Booting `nixos-minimal-16.03.1168.44b1d6b-x86_64-linux.iso` gets stuck in stage 1. I've seen this described in earlier issues, but this seems to be continuing to happen. I followed the steps from the manual and the wiki. I set the label of my USB drive to be NIXOS_ISO:

```
$ sudo file /dev/sdc1 -s
/dev/sdc1: DOS/MBR boot sector, code offset 0x58+2, OEM-ID "SYSLINUX", sectors/cluster 32, Media descriptor 0xf8, sectors/track 32, heads 255, hidden sectors 2, sectors 62844670 (volumes > 32 MB) , FAT (32 bit), sectors/FAT 15336, serial number 0xf5ca18e8, label: "NIXOS_ISO  "
```

Ran this against a couple of different systems with similar results. Let me know of anything I can do to help troubleshoot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17496

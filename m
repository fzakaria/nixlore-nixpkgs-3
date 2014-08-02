From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot from USB fails on MacBook5,1
Date: Sat, 02 Aug 2014 06:52:49 +0000
Message-ID: <3431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3431
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to boot my MacBook5,1 from a USB stick with NIXOS_14.04, and it failed with
```
<<< NixOS Stage 1 >>>
[...]
starting device mapper and LVM...
  No volume groups found
checking /dev/root...
[...]
fsck: fsck.hfsplus: No such file or directory
mounting /dev/root/ on /...
mount: mounting /dev/root on /mnt-root/ failed: No such device
[...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3431

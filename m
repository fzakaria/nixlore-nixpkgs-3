From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LUKS in stage 1 fails silently when keyFile is wrong
Date: Sat, 08 Jun 2019 08:49:51 +0000
Message-ID: <62855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62855
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LUKS phase of stage 1 fails silently if `boot.initrd.luks.devices.?device.keyFile` is set to a nonexistent path. I was following https://elvishjerricco.github.io/2018/12/06/encrypted-boot-on-zfs-with-nixos.html and got it to work in the end. I did not look into it further.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62855

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: When generating /etc/fstab, ZFS and NFS filesystems shouldn't be checked
Date: Mon, 29 Dec 2014 02:06:24 +0000
Message-ID: <5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5499
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up `systemd-fstab-generator` warnings such as `Checking was requested for "192.168.1.10:/mntpoint", but it is not a device.`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5499
base-commit: f637e27138d4af7769650a929f203ae87eb9c1ca

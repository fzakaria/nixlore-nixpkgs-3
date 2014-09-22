From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Dont Merge] nixos-iso: Add zfs / btrfs to supportedFilesystems
Date: Mon, 22 Sep 2014 20:40:12 +0000
Message-ID: <4213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4213
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this seem reasonable to everyone? My only worry is that zfs sometimes falls behind in supporting newer kernels which would cause the iso build to fail. It would be nice to be able to create zfs root installs and access zfs pools from the iso though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4213
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397

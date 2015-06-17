From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make it possible to boot NixOS from a SCSI Disk on KVM
Date: Wed, 17 Jun 2015 15:11:02 +0000
Message-ID: <8368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8368
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently NixOS can't boot from a SCSI disk as a KVM Guest.
I found this out while installing it on the new [Linode KVM
platform](https://www.linode.com/docs/platform/kvm#custom-kernel-configuration).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8368
base-commit: ff3972b217132a1e5cbf13d576ba65d500e3fa2b

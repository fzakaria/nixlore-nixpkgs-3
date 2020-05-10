From: "Renha" <Renha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Sun, 10 May 2020 23:02:32 +0000
Message-ID: <86291.c626403230@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-626403230
X-GitHub-Login: Renha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I've tried to run nixpkgs-review on macOS to help with the unset check, but either I've used the tool incorrectly (first time I've tried that) or there is some issue with building:

Result of `nixpkgs-review pr 86291` [1](https://github.com/Mic92/nixpkgs-review)

  11 package marked as broken and skipped:
- cloud-init
  - cloud-utils
  - python27Packages.guestfs
  - python37Packages.guestfs
  - python38Packages.guestfs
  - qemu_xen
  - qemu_xen-light
  - qemu_xen_4_10
  - qemu_xen_4_10-light
  - qemu_xen_4_8
  - qemu_xen_4_8-light

  4 package failed to build:
- out-of-tree
  - qemu
  - qemu_kvm
  - qemu_test

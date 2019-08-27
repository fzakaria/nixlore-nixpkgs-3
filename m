From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] update some coreboot-related packages
Date: Tue, 27 Aug 2019 07:41:36 +0000
Message-ID: <67547.c525181213@nixpkgs.nixlore.dev>
In-Reply-To: <67547@nixpkgs.nixlore.dev>
References: <67547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67547#issuecomment-525181213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the xen 4.10 packages failed to build even before the seabios update, so we should be ok

FYI nix-review said this:
```
4 package failed to build:
qemu_xen_4_10 qemu_xen_4_10-light xenPackages.xen_4_10-light xenPackages.xen_4_10-slim

11 package were build:
OVMF-CSM cbfstool cbmem ifdtool intelmetool nvramtool qemu_xen qemu_xen-light seabios xen-light xen-slim
```

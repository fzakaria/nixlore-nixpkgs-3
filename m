From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloud-utils includes qemu; package qemu-utils?
Date: Thu, 28 Mar 2019 03:02:59 +0000
Message-ID: <58469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58469
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm working on #58464 and realizing that 90% of the image being uploaded is a copy of `qemu`:

`image -> cloud-init -> cloud-utils -> qemu`

It looks like the referenced upstream package now uses `qemu-utils`. We should consider packaging it and using it instead and see if it cuts down on image size:

https://git.launchpad.net/cloud-utils/tree/debian/control

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58469

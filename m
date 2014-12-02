From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Ipxe
Date: Tue, 02 Dec 2014 17:10:12 +0000
Message-ID: <5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option to boot an iPXE script from the GRUB2 menu. That is, to install a netboot configuration to /boot.

Now the trick would be to get Hydra to build signed images that can be booted over the network... 1Mb install cd?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5208
base-commit: ebc96e4b0a86868b0f253aa0bc147e3988f9d9be

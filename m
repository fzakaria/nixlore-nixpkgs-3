From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Azure no longer needs a custom qemu
Date: Thu, 23 Jun 2016 00:03:36 +0000
Message-ID: <16437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16437
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever qemu is updated to 2.6 (#16436), then the azure image (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/azure-image.nix) can be modified to use the default qemu build and qemu-220 can be removed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16437

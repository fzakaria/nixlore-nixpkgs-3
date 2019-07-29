From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfs: Add xfs_repair to the initrd
Date: Mon, 29 Jul 2019 02:40:43 +0000
Message-ID: <65506.r267547199@nixpkgs.nixlore.dev>
In-Reply-To: <65506@nixpkgs.nixlore.dev>
References: <65506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65506#pullrequestreview-267547199
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please do something similar to what's done in f2fs
* https://github.com/NixOS/nixpkgs/blob/9a7492665bad0a6bc772e855634742ba2626801a/nixos/modules/tasks/filesystems/f2fs.nix#L16

in this module
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/xfs.nix

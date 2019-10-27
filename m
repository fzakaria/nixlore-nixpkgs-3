From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting btrfs as the default file system for OpenStack images
Date: Sun, 27 Oct 2019 12:41:29 +0000
Message-ID: <72084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not following the issue template, but this isn't a bug and also not really a new package request.

I was wondering if it is possible to support _btrfs_ when generating an OpenStack image. Currently, _ext4_ is hard-coded in `nixpkgs/nixos/modules/virtualisation/openstack-config.nix`, which isn't ideal for my use-case. I currently solve it by maintaining a fork of the repository, but this is far from ideal. Could this be changed, or is there a better way to tackle this issue?

Love the project, by the way!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72084

From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Sun, 29 Jun 2014 08:50:50 +0000
Message-ID: <3125.c47449091@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47449091
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also all my googling for nixos + zfs has shown that people use ext4 or btrfs as the boot filesystem, and the root is set as ZFS. Does NixOS support ZFS on the boot?

This article http://utcc.utoronto.ca/~cks/space/blog/linux/GrubZFSBootProblems indicates using ZFS on the `/boot` is a bit complex. With regards to the last paragraph, I did not find `zfs.mod` inside `/boot/grub`.

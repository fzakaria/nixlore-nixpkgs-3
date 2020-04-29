From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Wed, 29 Apr 2020 06:46:10 +0000
Message-ID: <85875.c621020208@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-621020208
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so for some reason it's not landing in the fstab. That'll be why it's not getting mounted — but I don't know why this is happening! I use NixOS with zfs on multiple machines, and have never had this problem. `fstab` is implemented by `nixos/modules/tasks/filesystems.nix` and I can't see anything there that would drop a filesystem like this.

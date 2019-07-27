From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs_repair is missing from initrd
Date: Sat, 27 Jul 2019 23:40:28 +0000
Message-ID: <8820.c515720952@nixpkgs.nixlore.dev>
In-Reply-To: <8820@nixpkgs.nixlore.dev>
References: <8820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8820#issuecomment-515720952
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue! A NixOS (19.03) initrd includes fsck.xfs, but that is only a bash script, which cannot actually fix a xfs partition.

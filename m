From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 4.19.38 broke zfs module
Date: Sat, 04 May 2019 12:32:29 +0000
Message-ID: <60907.c489322924@nixpkgs.nixlore.dev>
In-Reply-To: <60907@nixpkgs.nixlore.dev>
References: <60907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60907#issuecomment-489322924
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NeQuissimus 
and ZFS maintainers @wizeman @fpletz @globin 

This seems like the source of the issue : https://github.com/zfsonlinux/zfs/issues/8259
And it may be fixed with [ZoL 0.7.13](https://github.com/zfsonlinux/zfs/releases/tag/zfs-0.7.13) (which is already in NixOS 19.03 by the way)

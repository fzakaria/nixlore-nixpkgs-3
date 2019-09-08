From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: 5.2-rc7 -> 5.3-rc8
Date: Sun, 08 Sep 2019 12:09:17 +0000
Message-ID: <67111.c529196709@nixpkgs.nixlore.dev>
In-Reply-To: <67111@nixpkgs.nixlore.dev>
References: <67111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67111#issuecomment-529196709
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got ZFS to work by updating to the proposed 0.8.2 patchset (https://github.com/zfsonlinux/zfs/pull/9161). I had to revert one path-related commit to get it working. my tree is here:

https://github.com/jb55/zfs/tree/zfs-0.8.2

I'm currently running 5.3-rc7 nixos and nothing has exploded yet

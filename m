From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bcache: install udev rules outside initrd too
Date: Sat, 03 Jun 2017 08:43:10 +0000
Message-ID: <26344.r41916293@nixpkgs.nixlore.dev>
In-Reply-To: <26344@nixpkgs.nixlore.dev>
References: <26344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26344#pullrequestreview-41916293
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems all good to me!

I still wonder _why_ do we need to replace `/bin/sh` -- shouldn't it work given that `/bin/sh` is installed and I don't think udev isolates itself in a chroot/mount namespace? Still, less sources of impurity is anyway better.

Reviewed-by: abbradar <abbradar@users.noreply.github.com>

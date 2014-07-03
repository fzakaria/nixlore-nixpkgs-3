From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 00:17:38 +0000
Message-ID: <3125.c47853345@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47853345
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pool is just the zpool, whereas the pool/root is the dataset. Does this mean I don't actually need pool/root, and I can just use pool? The ZFS docs makes it seem that I always have to use datasets and not pools directly.

And yes it solved the problem thank you!

Ok so new question, why do we bother with legacy then? Why not just leave zfs to mount if there's a zfs-mount service?

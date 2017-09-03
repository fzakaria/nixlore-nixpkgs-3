From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install ignores command line flags depending on order
Date: Sun, 03 Sep 2017 12:37:37 +0000
Message-ID: <28913.c326802370@nixpkgs.nixlore.dev>
In-Reply-To: <28913@nixpkgs.nixlore.dev>
References: <28913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28913#issuecomment-326802370
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is documented in `nixos-install(8)`:

>       --chroot
>          Chroot into given installation. Any additional arguments passed are going to be executed inside the chroot.

And --chroot is *not* necessarily going to be the last argument.

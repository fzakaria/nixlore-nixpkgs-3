From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde4 install fails due to bad URL for kmplayer
Date: Sat, 20 Dec 2014 09:31:32 +0000
Message-ID: <5407.c67730378@nixpkgs.nixlore.dev>
In-Reply-To: <5407@nixpkgs.nixlore.dev>
References: <5407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5407#issuecomment-67730378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can quickly work around this e.g. by `nix-prefetch-url http://ftp.snt.utwente.nl/pub/os/linux/gentoo/distfiles/kmplayer-0.11.3d.tar.bz2` (re-run your failing build afterwards).

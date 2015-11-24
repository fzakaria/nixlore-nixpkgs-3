From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libopus doesn't compile
Date: Tue, 24 Nov 2015 21:29:40 +0000
Message-ID: <11232.c159410436@nixpkgs.nixlore.dev>
In-Reply-To: <11232@nixpkgs.nixlore.dev>
References: <11232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11232#issuecomment-159410436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some documentation [in the nix manual](http://nixos.org/nix/manual/#conf-build-chroot-dirs). On NixOS it would be just `nix.useChroot = true;` instead.

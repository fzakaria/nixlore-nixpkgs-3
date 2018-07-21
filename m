From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 21 Jul 2018 13:33:17 +0000
Message-ID: <43795.c406797021@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406797021
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've played with this a bit and here are sizes for cachix:

- 15M cachix
- 2.2M cachix.tar.xz

And using UPX:

- 3.1M cachix-upx
- 3.0M cachix-upx.tar.xz

Seems like using UPX and not (re?)compressing is the best way to go  for distributing static execs :)

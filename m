From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 29 Feb 2016 12:45:09 +0000
Message-ID: <4210.c190195973@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-190195973
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c I'll port then `repstopdf` to mkDerivation, hopefully you can combine it with new texlive. Sounds good?

There is no separate `repstopdf` package.

I was asking how to handle this best.

There is `epstopdf` package that works fine, but doesn't create the
`repstopdf` symlink. If the correct solution is just to have 
a single-symlink package, I can push such a trivial wrapper myself 
(I use it already). But initially I wondered whether @vcunat thinks 
there is a good way to specify such extra fixes in expressions like 
`epstopdf`, if there is an accepted better way, I would prefer to follow
it.

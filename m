From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.11 -> 1.1.15, add security patch.
Date: Thu, 26 Jan 2017 18:51:26 +0000
Message-ID: <21023.c275476250@nixpkgs.nixlore.dev>
In-Reply-To: <21023@nixpkgs.nixlore.dev>
References: <21023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21023#issuecomment-275476250
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @dtzWill. It's no huge deal, but I would vote for leaving off --disable-gcc-wrapper and letting musl build musl-gcc. It's handy for building static binaries. When I commented that line out locally and nix-env installed musl, I did get musl-gcc.

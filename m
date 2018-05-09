From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libomxil-bellagio: failing to build under GCC8
Date: Wed, 09 May 2018 14:22:14 +0000
Message-ID: <40213.c387755678@nixpkgs.nixlore.dev>
In-Reply-To: <40213@nixpkgs.nixlore.dev>
References: <40213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40213#issuecomment-387755678
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy-paste from IRC (for the record)

> I think I have two fixes for #40213, but what is preferable: setting `-Wno-error=array-bounds` or using `gcc7Stdenv`?
> I am sure that the first one compiles, the second one is currently building on my box

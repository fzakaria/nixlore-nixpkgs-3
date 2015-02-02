From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Mon, 02 Feb 2015 14:55:47 +0000
Message-ID: <5025.c72470006@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-72470006
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing those packages from `haskellPackages` is probably a bit extreme. I would keep them around and assume that everyone who cares about Haskell in Nixpkgs has heard of the ng package set by now and knows what he's doing when using the old versions. We'll throw all the old stuff out when GHC 7.10.x becomes our default compiler.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 13:09:17 +0000
Message-ID: <10250.c146191467@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146191467
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/wiki/Contributing

>  meta.platforms will tell Hydra to build binaries for specific platform targets. By default Hydra doesn't build anything. Don't set platforms.all or platforms.unix unless you've tested on both Darwin and Linux.

`meta.platforms` apparently says whether Hydra should build binaries, `disabled` whether or not it is a valid derivation at all.

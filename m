From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.04.1 -> 18.06.0
Date: Wed, 20 Jun 2018 23:31:39 +0000
Message-ID: <42248.c398929405@nixpkgs.nixlore.dev>
In-Reply-To: <42248@nixpkgs.nixlore.dev>
References: <42248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42248#issuecomment-398929405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review also wants to build welle-io, which fails as one of its dependencies uhd fails.
This is independent from this upgrade since uhd seems to be not compatible with the used boost version.

@tomberek @fpletz @ck3d 
https://hydra.nixos.org/build/75972034

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sun, 25 Apr 2021 05:08:01 +0000
Message-ID: <84826.c826255129@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-826255129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we just write an adapter (parser + transponder) to `nix` so that it can _instantiate_ and _evaluate_ `go.mod` properly.
> 
> ... coming from the serious doubt, that there would be any bits of information missing in `go.mod`.

yes: https://github.com/tweag/gomod2nix

From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Mon, 02 Nov 2020 07:18:20 +0000
Message-ID: <84826.c720286155@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-720286155
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just write an adapter (parser + transponder) to `nix` so that it can _instantiate_ and _evaluate_ `go.mod` properly.

... coming from the serious doubt, that there would be any bits of information missing in `go.mod`.

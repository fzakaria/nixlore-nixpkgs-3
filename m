From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Wed, 30 Dec 2020 04:20:24 +0000
Message-ID: <23955.c752322326@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-752322326
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Congrats! Your PRs all looked perfectly fin to me and I merged them.

> The predicted turf war between `mirage` and the nix infrastructure is also not happening, as it is pretty well behaved and uses standard ocaml tools like `dune`, `ocamlfind` and `ocamlbuild` which we have already figured out.

Glad to be wrong so far!

> Test and figure out other MirageOS targets like Xen

...but I suspect once we get into these interesting cross compilation cases, things will emerge :).

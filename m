From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Google's Xi-editor
Date: Wed, 31 Jan 2018 15:44:32 +0000
Message-ID: <32713.c361972705@nixpkgs.nixlore.dev>
In-Reply-To: <32713@nixpkgs.nixlore.dev>
References: <32713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32713#issuecomment-361972705
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The only catch is that the Rust code is in the rust/ directory instead of in the root of the repository.

There is a `sourceRoot` option during the [unpack stage](https://nixos.org/nixpkgs/manual/#ssec-unpack-phase). See [here](https://github.com/ayyjayess/nixpkgs/blob/317f4d6a08bc48ef1daf352bdc1ff54f0c47b071/pkgs/applications/editors/xi/xi-core.nix#L14), although I'm still looking at how to package the [frontends](https://github.com/ayyjayess/nixpkgs/tree/xi_wip/pkgs/applications/editors/xi).

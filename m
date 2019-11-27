From: "XVilka" <XVilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml package version bump to 4.09.0
Date: Wed, 27 Nov 2019 07:21:18 +0000
Message-ID: <74307.c558963698@nixpkgs.nixlore.dev>
In-Reply-To: <74307@nixpkgs.nixlore.dev>
References: <74307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74307#issuecomment-558963698
X-GitHub-Login: XVilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl but why repology shows the 4.07.1 as the latest version in the nixpkgs? See the link in the issue, then grep for `nixpkgs`.

Indeed, I see now https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/ocaml-packages.nix#L1145

I wonder, is this a repology bug?

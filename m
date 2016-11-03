From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:26:27 +0000
Message-ID: <20090.rc86331505@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86326620@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86326620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86331505
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ptime/default.nix b/pkgs/development/ocaml-modules/ptime/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "1lihkhzskzwxskiarh4mvf7gbz5nfv25vmazbfz81m344i32a5pj";
> +  };
> +
> +  unpackCmd = "tar -xf $curSrc";
> +
> +  buildInputs = [ ocaml findlib ocamlbuild topkg opam ];
> +
> +  propagatedBuildInputs = [ result ];

No, is correct like this.

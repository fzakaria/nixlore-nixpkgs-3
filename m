From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Sun, 18 Dec 2016 15:06:02 +0000
Message-ID: <21261.rc92943235@nixpkgs.nixlore.dev>
In-Reply-To: <21261.patch.6f48e4d99dfa@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev> <21261.patch.6f48e4d99dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#discussion_r92943235
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
> @@ -1,43 +1,32 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/ocsigen/eliom/archive/${version}.tar.gz";
> -    sha256 = "1g9wq2qpn0sgzyb6iq0h9afq5p68il4h8pc7jppqsislk87m09k7";
> +    sha256 = "1yaqi5fdzvi2ga412chw5rk3533a3xamwfmias1crk793d43cmpc";
>    };
>  
>    patches = [ ./camlp4.patch ];

actually, camlp4 needs to be added back to the dependencies

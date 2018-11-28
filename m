From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 28 Nov 2018 10:30:43 +0000
Message-ID: <51172.rc237024763@nixpkgs.nixlore.dev>
In-Reply-To: <51172.rc237017193@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev> <51172.rc237017193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#discussion_r237024763
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1wyffskbkzj5zyhjnnpip80xzsjcr3p0q5486z3wdwabnysnhn8n";
>    };
>  
> -  nativeBuildInputs = [ autoconf automake libtool bison ];
> +  nativeBuildInputs = [ autoconf automake libtool bison pcre.dev ];

We can push this to staging.

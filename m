From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: 4.2.0 -> 4.2.2 and fixing build
Date: Sat, 14 Sep 2019 01:43:56 +0000
Message-ID: <68728.rc324407860@nixpkgs.nixlore.dev>
In-Reply-To: <68728.rc324407805@nixpkgs.nixlore.dev>
References: <68728@nixpkgs.nixlore.dev> <68728.rc324407805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68728#discussion_r324407860
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/setools/default.nix b/pkgs/os-specific/linux/setools/default.nix
> @@ -8,16 +8,16 @@ with python3.pkgs;
> [...]
> -    sha256 = "1bjwcvr6rjx79cdcvaxn68bdrnl4f2a8gnnqsngdxhkhwpddksjy";
> +    sha256 = "18kklv26dwm2fdjjzfflvxsq83b2svnwf4g18xq7wsfsri121a90";
>    };
>  
> -  nativeBuildInputs = [ bison flex swig ];
> +  nativeBuildInputs = [ cython ];
>    buildInputs = [ libsepol ];
>    propagatedBuildInputs = [ enum34 libselinux networkx ]

Its linked in the related issue, this is within networkx.

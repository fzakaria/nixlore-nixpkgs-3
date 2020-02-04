From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lobster: init at unstable-2020-01-22
Date: Tue, 04 Feb 2020 18:01:44 +0000
Message-ID: <78562.rc374831384@nixpkgs.nixlore.dev>
In-Reply-To: <78562.patch.d42700700dee@nixpkgs.nixlore.dev>
References: <78562@nixpkgs.nixlore.dev> <78562.patch.d42700700dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78562#discussion_r374831384
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lobster/default.nix b/pkgs/development/compilers/lobster/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      xorg.libXext
> +    ];
> +
> +  preConfigure = "cd dev";
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://strlen.com/lobster";

this is https https://aardappel.github.io/lobster/README_FIRST.html, but links to this site too

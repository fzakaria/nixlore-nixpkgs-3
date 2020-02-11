From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lobster: init at unstable-2020-01-22
Date: Tue, 11 Feb 2020 08:10:01 +0000
Message-ID: <78562.rc377486853@nixpkgs.nixlore.dev>
In-Reply-To: <78562.rc374831384@nixpkgs.nixlore.dev>
References: <78562@nixpkgs.nixlore.dev> <78562.rc374831384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78562#discussion_r377486853
X-GitHub-Login: fgaz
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

Are you saying that I should use that url for `homepage`? Shouldn't it be the canonical one?

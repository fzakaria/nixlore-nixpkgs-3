From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Wed, 31 Jul 2019 18:31:52 +0000
Message-ID: <65619.rc309370555@nixpkgs.nixlore.dev>
In-Reply-To: <65619.rc309115067@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.rc309115067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r309370555
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  rm -f aiger.o_32
> +  gcc -g -O3 -c aiger.c
> +  make
> +  '';
> +
> +  installPhase = ''
> +  mkdir -p $out/bin
> +  cp ls4 $out/bin

Done.

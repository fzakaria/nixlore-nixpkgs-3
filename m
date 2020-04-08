From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Wed, 08 Apr 2020 17:36:55 +0000
Message-ID: <84730.rc405697648@nixpkgs.nixlore.dev>
In-Reply-To: <84730.rc405638848@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev> <84730.rc405638848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#discussion_r405697648
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ autoconf mlton ];
> +
> +  enableParallelBuilding = true;
> +
> +  configurePhase = ''
> +    ./autobuild
> +    ./configure --prefix=$out

Fixed!

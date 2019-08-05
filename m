From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Mon, 05 Aug 2019 06:05:28 +0000
Message-ID: <65567.rc310448210@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc308519469@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc308519469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r310448210
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/diasurgical/devilutionX.git";
> +    inherit rev;
> +    sha256 = "0s812km118qq5pzlzvzfndvag0mp6yzvm69ykc97frdiq608zw4f";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${SDL2_ttf}/include/SDL2";

Maybe we should create a new issue regarding `SDL2_ttf` ?

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: init at 2.6.0
Date: Sat, 11 Feb 2017 21:19:47 +0000
Message-ID: <22680.rc100677097@nixpkgs.nixlore.dev>
In-Reply-To: <22680.patch.a82b3dd8e22e@nixpkgs.nixlore.dev>
References: <22680@nixpkgs.nixlore.dev> <22680.patch.a82b3dd8e22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22680#discussion_r100677097
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/creduce/default.nix b/pkgs/development/tools/misc/creduce/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  propagatedNativeBuildInputs = perlDeps;
> +  propagatedUserEnvPkgs = perlDeps;
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "a C program reducer";

Please capitalize the description

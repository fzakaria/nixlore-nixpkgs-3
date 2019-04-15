From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trezor encrypt
Date: Mon, 15 Apr 2019 17:20:34 +0000
Message-ID: <58968.rc275463147@nixpkgs.nixlore.dev>
In-Reply-To: <58968.rc275460297@nixpkgs.nixlore.dev>
References: <58968@nixpkgs.nixlore.dev> <58968.rc275460297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58968#discussion_r275463147
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezorencrypt/default.nix b/pkgs/tools/misc/trezorencrypt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  hardeningDisable = [ "fortify" ];
> +
> +  goPackagePath = "github.com/petrkr/trezorencrypt";
> +
> +  src = fetchFromGitHub {
> +    owner  = "petrkr";
> +    repo   = "trezorencrypt";
> +    rev    = "${version}";

So name of nix's package will not contain that 'v' ?right?

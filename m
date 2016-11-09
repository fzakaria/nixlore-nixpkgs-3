From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simplenote: init at 1.0.6
Date: Wed, 09 Nov 2016 15:46:16 +0000
Message-ID: <20265.rc87217396@nixpkgs.nixlore.dev>
In-Reply-To: <20265.patch.45573369416d@nixpkgs.nixlore.dev>
References: <20265@nixpkgs.nixlore.dev> <20265.patch.45573369416d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20265#discussion_r87217396
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${pkgver}/${name}.deb";
> +    md5 = "752fa5f16e22f3a8e5cc4a87195099de";
> +    name = "${name}.deb";
> +  };
> +
> +  buildCommand = let
> +
> +  packages = [

Please, increase indentation level after `let`

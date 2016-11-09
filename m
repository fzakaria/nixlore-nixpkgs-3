From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simplenote: init at 1.0.6
Date: Wed, 09 Nov 2016 15:44:57 +0000
Message-ID: <20265.rc87217082@nixpkgs.nixlore.dev>
In-Reply-To: <20265.patch.45573369416d@nixpkgs.nixlore.dev>
References: <20265@nixpkgs.nixlore.dev> <20265.patch.45573369416d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20265#discussion_r87217082
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> + stdenv.mkDerivation rec {
> +
> +  name = "simplenote-${pkgver}";
> +  pkgver = "1.0.6";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${pkgver}/${name}.deb";

Can't we build it from source?

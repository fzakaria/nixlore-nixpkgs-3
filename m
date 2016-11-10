From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplenote: init at 1.0.6
Date: Thu, 10 Nov 2016 21:30:21 +0000
Message-ID: <20289.rc87489579@nixpkgs.nixlore.dev>
In-Reply-To: <20289.rc87489193@nixpkgs.nixlore.dev>
References: <20289@nixpkgs.nixlore.dev> <20289.rc87489193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20289#discussion_r87489579
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  name = "simplenote-${pkgver}";
> +  pkgver = "1.0.6";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${pkgver}/${name}.deb";
> +    md5 = "752fa5f16e22f3a8e5cc4a87195099de";
> +    name = "${name}.deb";
> +  };

Okey.I will have a look at it.

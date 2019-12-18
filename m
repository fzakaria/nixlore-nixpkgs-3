From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:42:22 +0000
Message-ID: <75866.rc359348343@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359348343
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  sourceRoot = "libspnav-0.2.3/examples/cube";
> +
> +  buildInputs = [ libX11 mesa_glu libspnav ];
> +
> +  configureFlags = [ "--disable-debug" ];
> +
> +  installPhase = ''

this should probably be indented

From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifywm-unstable: init at 2016-11-28
Date: Sun, 14 Oct 2018 02:57:22 +0000
Message-ID: <47955.rc224977446@nixpkgs.nixlore.dev>
In-Reply-To: <47955.rc224977306@nixpkgs.nixlore.dev>
References: <47955@nixpkgs.nixlore.dev> <47955.rc224977306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47955#discussion_r224977446
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifywm/default.nix b/pkgs/applications/audio/spotifywm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ xorg.libX11 ];
> +
> +  propagatedBuildInputs = [ spotify ];
> +
> +  installPhase = ''
> +    echo "#!/bin/sh" > spotifywm

Thanks, I just made the change.

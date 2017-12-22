From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Fri, 22 Dec 2017 18:52:53 +0000
Message-ID: <32924.rc158542030@nixpkgs.nixlore.dev>
In-Reply-To: <32924.rc158526010@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.rc158526010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158542030
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,88 @@
> [...]
> +, pyxdg
> +, withLibao ? true, libao
> +, withPulse ? false, libpulseaudio
> +, withAlsa ? false, alsaLib
> +, withOss ? false
> +, withFlite ? true, flite
> +, withFestival ? false # TODO: , festival-freebsoft-utils
> +, withEspeak-ng ? true, espeak-ng, sonic, pcaudiolib

Done.
It makes the file contents confusing however: where to write `-ng` and where not?

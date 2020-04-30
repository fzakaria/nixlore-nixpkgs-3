From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Thu, 30 Apr 2020 04:26:36 +0000
Message-ID: <84873.rc417746015@nixpkgs.nixlore.dev>
In-Reply-To: <84873.rc417738294@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev> <84873.rc417738294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873#discussion_r417746015
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
> @@ -28,5 +28,21 @@ else symlinkJoin {
>          wrapProgram $out/bin/cataclysm-tiles \
>              --add-flags "--datadir $out/share/cataclysm-dda/"
>      fi
> +
> +    # Launch the wrapped proglam

Sorry. Fixed.

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtris: init at 1.15
Date: Tue, 09 Apr 2019 10:14:28 +0000
Message-ID: <59192.rc273420524@nixpkgs.nixlore.dev>
In-Reply-To: <59192.rc273401350@nixpkgs.nixlore.dev>
References: <59192@nixpkgs.nixlore.dev> <59192.rc273401350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59192#discussion_r273420524
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xtris/default.nix b/pkgs/games/xtris/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      s:mkdir:mkdir -p:g
> +      s:^CFLAGS:#CFLAGS:
> +    ' Makefile
> +  '';
> +  buildInputs = [ xorg.libX11 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "xtris is a multi-player version of the classical game of Tetris, for the X Window system";

done

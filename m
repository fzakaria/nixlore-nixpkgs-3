From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 13:53:31 +0000
Message-ID: <39968.rc186088859@nixpkgs.nixlore.dev>
In-Reply-To: <39968.rc186086861@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev> <39968.rc186086861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#discussion_r186088859
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xidlehook/default.nix b/pkgs/tools/X11/xidlehook/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    sha256 = "1jdy85sh7w8drcahx33swqwnv2ik7rpxl0hc07waxw3iwwk63m66";
> +  };
> +
> +  cargoSha256 = "0a1bl6fnfw6xy71q3b5zij52p9skylj1ivqj8my44bfsid2qfn7d";
> +
> +  buildInputs = [ x11 xorg.libXScrnSaver libpulseaudio ];
> +  propagatedBuildInputs = [ pkgconfig makeWrapper ];

Here is some more information in the  [manual](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) :)

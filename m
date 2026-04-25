From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 25 Apr 2026 16:35:32 +0000
Message-ID: <513364.rc3142249678@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3142249678
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425163532.qgl0mB5oX629tPrv8XUUsiaJyHdfD3Jd-1bRylyvfwE@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    libx11
> +    libxext
> +    tcl
> +    tk
> +    tk.dev
> +  ];
> +
> +  configureFlags = [

Some of these are automatically added by mkTclDerivation https://github.com/NixOS/nixpkgs/blob/09478df5fc81dcb06317dd7ef2d90c658a60c3d0/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix#L12

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:40:15 +0000
Message-ID: <513364.rc3408645243@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408645243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613214015.-gquXoS51dea1gpyhi0ecVnEfWUYeWlXHDNrGG4psE8@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [
> +    libx11
> +    libxext
> +    tcl
> +    tk
> +    tk.dev

The dev output should be choosen automatically

From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 22:56:33 +0000
Message-ID: <595036.rc4792732494@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4792732494
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203225633.seQLsgcrxVz0kISd6CVaJMAT8Wc1yC_42oaiz-kle6Y@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    sdl3-ttf
> +    webkitgtk_6_0
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"

```suggestion
    "-DCMAKE_INSTALL_LIBDIR=libexec"
```

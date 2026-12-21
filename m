From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blink-qt: 7.1.3 -> 7.4.0; update dependencies
Date: Mon, 21 Dec 2026 10:07:49 +0000
Message-ID: <605391.rc4999604358@nixpkgs.nixlore.dev>
In-Reply-To: <605391.patch.187b0a96b867@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev> <605391.patch.187b0a96b867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391#discussion_r4999604358
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221100749.Xhvcx9gBZYfjTLhrx6KO0RxHkspEn6C56VdEjVgs9Do@z>

> diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
> @@ -4,23 +4,32 @@
> [...]
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    qt6Packages.wrapQtAppsHook
> +    wrapGAppsHook3
> +  ];
>  
>    build-system = with python3Packages; [
>      cython_3_2

Latest version `cython` works.

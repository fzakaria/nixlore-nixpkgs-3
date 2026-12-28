From: "johman10" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flood-for-transmission: 1.0.1 -> 2.1.0
Date: Mon, 28 Dec 2026 10:07:29 +0000
Message-ID: <607556.rc5072658951@nixpkgs.nixlore.dev>
In-Reply-To: <607556.rc5068786964@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev> <607556.rc5068786964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556#discussion_r5072658951
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -8,23 +8,25 @@
> [...]
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "johman10";
>      repo = "flood-for-transmission";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-c1K7ldraw9lzVtABz39B9569jHEuo6N3Iy8aCCfBOXE=";
> +    hash = "sha256-DnbGOyrNCQsXa2sFic6wU9E+acWOa+rJWO5dTPemp+E=";

Handled in e26126640e2548c1be3328c19a4e27db4d4df8bb.

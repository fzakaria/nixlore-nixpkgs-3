From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:07:14 +0000
Message-ID: <84122.rc405216771@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405216771
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/jquery.nix b/nixos/lib/testing/jquery.nix
> @@ -23,8 +24,8 @@ stdenv.mkDerivation rec {
>        mkdir -p "$out/js"
>        cp -v "$src" "$out/js/jquery.js"
>        ${optionalString compressed ''
> -        (cd "$out/js" && ln -s jquery.js jquery.min.js)
> -      ''}
> +      (cd "$out/js" && ln -s jquery.js jquery.min.js)
> +    ''}

should be indented

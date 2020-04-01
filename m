From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] babashka: 0.0.71 -> 0.0.78
Date: Wed, 01 Apr 2020 13:45:28 +0000
Message-ID: <83776.rc401626830@nixpkgs.nixlore.dev>
In-Reply-To: <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev> <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776#discussion_r401626830
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
> @@ -37,19 +39,44 @@ stdenv.mkDerivation rec {
> [...]
> +    - Batteries included (tools.cli, cheshire, ...)
> +    - Library support via popular tools like the clojure CLI
> +    '';
> +    homepage = "https://github.com/borkdude/babashka";
>      license = licenses.epl10;
>      platforms = graalvm8.meta.platforms;
> -    maintainers = with maintainers; [ DerGuteMoritz ];
> +    maintainers = with maintainers; [ bhougland jlesquembre DerGruteMoritz ];

the spelling of this maintainer is DerGuteMoritz

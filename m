From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mint-lang: Init at 2018.05.27
Date: Wed, 30 May 2018 15:35:11 +0000
Message-ID: <41148.rc191816384@nixpkgs.nixlore.dev>
In-Reply-To: <41148.patch.ba1268fd9d55@nixpkgs.nixlore.dev>
References: <41148@nixpkgs.nixlore.dev> <41148.patch.ba1268fd9d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41148#discussion_r191816384
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  installPhase = ''true'';
> +
> +  meta = {
> +    description = "A refreshing language for the front-end web.";
> +    homepage = https://mint-lang.com/;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = with stdenv.lib.maintainers; [ manveru ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];

Why just these platforms? IIRC crystal supports others too, e.g. aarch64.

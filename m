From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rendersvg: init at 0.7.0
Date: Mon, 05 Aug 2019 11:48:32 +0000
Message-ID: <52433.rc310564987@nixpkgs.nixlore.dev>
In-Reply-To: <52433.patch.0913c1ee7b9b@nixpkgs.nixlore.dev>
References: <52433@nixpkgs.nixlore.dev> <52433.patch.0913c1ee7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52433#discussion_r310564987
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rendersvg/default.nix b/pkgs/applications/graphics/rendersvg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  installPhase = ''
> +    install -D ../../target/release/rendersvg $out/bin/rendersvg
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A SVG rendering application based on resvg";
> +    homepage = https://github.com/RazrFalcon/resvg/tree/master/tools/rendersvg;

Please quote.

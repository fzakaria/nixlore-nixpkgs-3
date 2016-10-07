From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camingo-code: init at 1.0
Date: Fri, 07 Oct 2016 00:16:08 +0000
Message-ID: <19310.rc82311218@nixpkgs.nixlore.dev>
In-Reply-To: <19310.rc82307691@nixpkgs.nixlore.dev>
References: <19310@nixpkgs.nixlore.dev> <19310.rc82307691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19310#discussion_r82311218
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/camingo-code/default.nix b/pkgs/data/fonts/camingo-code/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    mkdir -p $out/share/doc/${name}
> +    cp -v camingo-code/*.ttf $out/share/fonts/truetype/
> +    cp -v camingo-code/*.txt $out/share/doc/${name}/
> +  '';
> +
> +  meta = with stdenv.lib; {

Please do :)

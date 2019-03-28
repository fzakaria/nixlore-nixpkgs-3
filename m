From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nika-fonts: init at 1.0.0
Date: Thu, 28 Mar 2019 21:01:06 +0000
Message-ID: <58495.rc270197557@nixpkgs.nixlore.dev>
In-Reply-To: <58495.patch.ea2135894fd2@nixpkgs.nixlore.dev>
References: <58495@nixpkgs.nixlore.dev> <58495.patch.ea2135894fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58495#discussion_r270197557
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nika-fonts/default.nix b/pkgs/data/fonts/nika-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/nika-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/nika-fonts
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rastikerdar/nika-font;

Page not found

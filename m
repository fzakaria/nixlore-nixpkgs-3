From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-design-icons: init at 3.2.89
Date: Sat, 29 Dec 2018 21:34:37 +0000
Message-ID: <52969.rc244511975@nixpkgs.nixlore.dev>
In-Reply-To: <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
References: <52969@nixpkgs.nixlore.dev> <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52969#discussion_r244511975
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp $src/fonts/*.svg $out/share/fonts/svg/
> +    cp $src/fonts/*.ttf $out/share/fonts/truetype/
> +    cp $src/fonts/*.woff $out/share/fonts/woff/
> +    cp $src/fonts/*.woff2 $out/share/fonts/woff2/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Contains 3200+ Material Design Icons from the Community";

I'd personally leave out the "Contains"

From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpapp: init at 1.0
Date: Tue, 19 Mar 2019 08:14:15 +0000
Message-ID: <57893.rc266769105@nixpkgs.nixlore.dev>
In-Reply-To: <57893.rc266766538@nixpkgs.nixlore.dev>
References: <57893@nixpkgs.nixlore.dev> <57893.rc266766538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57893#discussion_r266769105
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/jumpapp/default.nix b/pkgs/tools/X11/jumpapp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sed -i "2 i export PATH=${perl}/bin:\$PATH" $out/bin/jumpappify-desktop-entry
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/mkropat/jumpapp;
> +    description = "A run-or-raise application switcher for any X11 desktop";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ ];

done

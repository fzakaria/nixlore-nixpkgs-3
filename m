From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colort: init at unstable-2017-03-13
Date: Sun, 19 Mar 2017 19:37:11 +0000
Message-ID: <24041.rc106816094@nixpkgs.nixlore.dev>
In-Reply-To: <24041.patch.14d676dfcf74@nixpkgs.nixlore.dev>
References: <24041@nixpkgs.nixlore.dev> <24041.patch.14d676dfcf74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24041#discussion_r106816094
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colort/default.nix b/pkgs/applications/misc/colort/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = {
> +    description = "A program for 'tinting' color values";
> +    homepage = https://github.com/neeasade/colort;
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.all;

Can you also add yourself as a maintainer here?

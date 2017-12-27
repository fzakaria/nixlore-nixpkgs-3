From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: init at 2.5.1
Date: Wed, 27 Dec 2017 12:30:44 +0000
Message-ID: <33101.rc158807219@nixpkgs.nixlore.dev>
In-Reply-To: <33101.patch.2740ce877b35@nixpkgs.nixlore.dev>
References: <33101@nixpkgs.nixlore.dev> <33101.patch.2740ce877b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33101#discussion_r158807219
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jbake/default.nix b/pkgs/development/tools/jbake/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    installPhase = ''
> +        mkdir -p $out
> +        cp -r $name/* $out
> +    '';
> +
> +    meta = with stdenv; {
> +        description = "JBake is a Java based, open source, static site/blog generator for developers & designers";
> +        homepage = "http://http://jbake.org/";

typo

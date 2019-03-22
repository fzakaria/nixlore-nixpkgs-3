From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the Janet programming language.
Date: Fri, 22 Mar 2019 22:07:13 +0000
Message-ID: <57549.rc268354161@nixpkgs.nixlore.dev>
In-Reply-To: <57549.rc268329053@nixpkgs.nixlore.dev>
References: <57549@nixpkgs.nixlore.dev> <57549.rc268329053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57549#discussion_r268354161
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir "$out"
> +    PREFIX="$out" make install
> +  '';
> +
> +  meta = with stdenv.lib; {

Should I just add myself to the maintainer list?

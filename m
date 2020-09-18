From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 18 Sep 2020 02:43:30 +0000
Message-ID: <80075.rc490668179@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r490668179
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    inherit pname version;
> +
> +    meta = with stdenv.lib; {
> +      description = "A build tool to run Flutter applications on desktop";
> +      homepage = "https://github.com/go-flutter-desktop/hover";
> +      license = licenses.bsd3;
> +      platforms = platforms.linux ++ platforms.darwin;
> +      maintainers = [ maintainers.ericdallo maintainers.thiagokokada];

:+1: .

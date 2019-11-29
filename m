From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.12.1.0
Date: Fri, 29 Nov 2019 01:19:05 +0000
Message-ID: <74557.rc351953011@nixpkgs.nixlore.dev>
In-Reply-To: <74557.patch.bb104abf6365@nixpkgs.nixlore.dev>
References: <74557@nixpkgs.nixlore.dev> <74557.patch.bb104abf6365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74557#discussion_r351953011
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2594,6 +2594,7 @@ package-maintainers:
>    cdepillabout:
>      - pretty-simple
>      - purescript
> +    - spago

@peti `spago` isn't actually on Hackage (instead I pull it from github), so is it okay to add spago to the list of packages I maintain here?  Will anything bad happen if I add myself here?

Is this list strictly only for packages that are on Hackage?

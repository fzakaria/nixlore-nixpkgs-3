From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.12.1.0
Date: Fri, 29 Nov 2019 19:10:22 +0000
Message-ID: <74557.rc352228857@nixpkgs.nixlore.dev>
In-Reply-To: <74557.rc351953011@nixpkgs.nixlore.dev>
References: <74557@nixpkgs.nixlore.dev> <74557.rc351953011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74557#discussion_r352228857
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2594,6 +2594,7 @@ package-maintainers:
>    cdepillabout:
>      - pretty-simple
>      - purescript
> +    - spago

> Is this list strictly only for packages that are on Hackage?

The only effect this change will have is that `hackage2nix` will refuse configuration files that mark this package as broken (since it has a maintainer that is going to fix the build, eventually).

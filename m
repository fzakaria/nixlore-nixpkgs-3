From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: renamed without camelCase
Date: Sat, 08 Oct 2016 09:24:15 +0000
Message-ID: <19356.rc82499255@nixpkgs.nixlore.dev>
In-Reply-To: <19356.patch.68ae705ce5ac@nixpkgs.nixlore.dev>
References: <19356@nixpkgs.nixlore.dev> <19356.patch.68ae705ce5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19356#discussion_r82499255
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -1553,7 +1553,7 @@ default-package-overrides:
>    - shake-language-c ==0.10.0
>    - shakespeare ==2.0.11.1
>    - shell-conduit ==4.5.2
> -  - ShellCheck ==0.4.4
> +  - shellcheck ==0.4.4

We cannot choose arbitrary names where; this file must refer to the packages under the name they have on Hackage.

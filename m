From: "serhiip" <serhiip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universum 1.6.0 is no longer broken
Date: Mon, 14 Oct 2019 17:56:39 +0000
Message-ID: <71094.rc334596954@nixpkgs.nixlore.dev>
In-Reply-To: <71094.rc334456677@nixpkgs.nixlore.dev>
References: <71094@nixpkgs.nixlore.dev> <71094.rc334456677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71094#discussion_r334596954
X-GitHub-Login: serhiip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2255,7 +2255,7 @@ default-package-overrides:
>    - universe-instances-extended ==1.1.1
>    - universe-instances-trans ==1.1
>    - universe-reverse-instances ==1.1
> -  - universum ==1.5.0
> +  - universum ==1.6.0

Ok, I see - reverted back

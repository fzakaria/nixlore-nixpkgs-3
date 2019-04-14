From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Sun, 14 Apr 2019 13:40:49 +0000
Message-ID: <59424.rc275157588@nixpkgs.nixlore.dev>
In-Reply-To: <59424.patch.e916cdf02de6@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.patch.e916cdf02de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r275157588
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -43,6 +56,15 @@ in {
>          '';
>        };
>  
> +      package = mkOption {

I only see one version of this package in nixpkgs. Is this option necessary?

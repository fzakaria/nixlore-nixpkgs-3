From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Wed, 12 Jun 2019 01:13:18 +0000
Message-ID: <58362.rc292715155@nixpkgs.nixlore.dev>
In-Reply-To: <58362.patch.0e6f1831172d@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.patch.0e6f1831172d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r292715155
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16460,6 +16460,19 @@ let
>      };
>    };
>  
> +  TextNSP = buildPerlPackage rec {

@bzizou You'll need to add this as a separate commit.

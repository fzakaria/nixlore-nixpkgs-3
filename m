From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FindLib: init at 1.04
Date: Mon, 11 Nov 2019 10:48:22 +0000
Message-ID: <73202.rc344654375@nixpkgs.nixlore.dev>
In-Reply-To: <73202.patch.c4329144917f@nixpkgs.nixlore.dev>
References: <73202@nixpkgs.nixlore.dev> <73202.patch.c4329144917f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73202#discussion_r344654375
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7326,7 +7326,20 @@ let
> [...]
> +    };
> +    meta = with stdenv.lib; {
> +      description = "Helper to smartly find libs to use in the filesystem tree";
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +
> + FontAFM = buildPerlPackage {

This line has been unnecessarily modified, removing a preceding space.

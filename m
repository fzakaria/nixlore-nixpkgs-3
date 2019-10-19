From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptScryptKDF: init at 0.010
Date: Sat, 19 Oct 2019 02:28:04 +0000
Message-ID: <71128.rc336718613@nixpkgs.nixlore.dev>
In-Reply-To: <71128.patch.0486eacdbb24@nixpkgs.nixlore.dev>
References: <71128@nixpkgs.nixlore.dev> <71128.patch.0486eacdbb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71128#discussion_r336718613
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3451,6 +3451,23 @@ let
>      };
>    };
>  
> +  CryptScryptKDF = buildPerlModule rec {

Fixed

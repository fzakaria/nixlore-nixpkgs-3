From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Fri, 24 Feb 2017 19:06:53 +0000
Message-ID: <23080.rc103010113@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.f9429cc7f8b5@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.f9429cc7f8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r103010113
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14958,4 +14958,19 @@ let self = _self // overrides; _self = with self; {
>      };
>    };
>  
> +  WebServiceLinode = buildPerlModule rec {

Please add this package in a separate commit with the message: `perlPackages.WebServiceLinode: init at 0.28`

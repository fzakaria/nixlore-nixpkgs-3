From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Wed, 14 Oct 2020 06:54:46 +0000
Message-ID: <56267.rc504442413@nixpkgs.nixlore.dev>
In-Reply-To: <56267.rc504385889@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev> <56267.rc504385889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#discussion_r504442413
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13885,6 +13885,24 @@ let
>       };
>    };
>  
> +  NetServerSSPrefork = buildPerlPackage {
> +     pname = "Net-Server-SS-PreFork";
> +     version = "0.06pre";

@volth Sorry, I missed your previous review+suggestion regarding version.  I assume that `0.06pre` is preferred over `unstable-2017-06-08`?

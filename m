From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Thu, 26 Sep 2019 13:34:34 +0000
Message-ID: <67932.rc328615544@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r328615544
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11494,6 +11494,8 @@ in
>      automake = automake111x;
>    };
>  
> +  kf5gpgmepp = callPackage ../development/libraries/kf5gpgmepp { };

this should be ```libsForQt5.callPackage```

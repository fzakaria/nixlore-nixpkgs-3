From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hl1110 : init at 3.0.1-1
Date: Sat, 23 Dec 2017 23:43:46 +0000
Message-ID: <32605.rc158591000@nixpkgs.nixlore.dev>
In-Reply-To: <32605.patch.cbe48055929d@nixpkgs.nixlore.dev>
References: <32605@nixpkgs.nixlore.dev> <32605.patch.cbe48055929d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32605#discussion_r158591000
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8761,6 +8761,8 @@ with pkgs;
>      inherit (perlPackages) IOStringy;
>    };
>  
> +  hl1110 = callPackage_i686 ../misc/cups/drivers/hl1110 { };

It belongs near other `cups/drivers` in `all-packages.nix`.

Could you rename it to `cups-brother-hl1110`?

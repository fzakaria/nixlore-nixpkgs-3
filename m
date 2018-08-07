From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smarty3-i18n: Init at 1.0
Date: Tue, 07 Aug 2018 16:09:14 +0000
Message-ID: <44622.rc208293028@nixpkgs.nixlore.dev>
In-Reply-To: <44622.rc208283106@nixpkgs.nixlore.dev>
References: <44622@nixpkgs.nixlore.dev> <44622.rc208283106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44622#discussion_r208293028
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5186,6 +5186,7 @@ with pkgs;
>    };
>  
>    smarty3 = callPackage ../development/libraries/smarty3 { };
> +  smarty3-i18n = callPackage ../development/libraries/smarty3-18n { };

Thank you! I didn't see that

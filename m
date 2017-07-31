From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 31 Jul 2017 07:22:09 +0000
Message-ID: <27790.rc130285942@nixpkgs.nixlore.dev>
In-Reply-To: <27790.patch.8e541c08d646@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev> <27790.patch.8e541c08d646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#discussion_r130285942
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13290,6 +13290,11 @@ with pkgs;
>  
>    adobe-reader = callPackage_i686 ../applications/misc/adobe-reader { };
>  
> +  masterpdfeditor = callPackage ../applications/misc/masterpdfeditor {

I think you're supposed to use `libsForQt5.callPackage`

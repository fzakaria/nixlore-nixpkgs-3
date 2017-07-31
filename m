From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 31 Jul 2017 07:40:29 +0000
Message-ID: <27790.rc130288422@nixpkgs.nixlore.dev>
In-Reply-To: <27790.rc130285942@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev> <27790.rc130285942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#discussion_r130288422
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13290,6 +13290,11 @@ with pkgs;
>  
>    adobe-reader = callPackage_i686 ../applications/misc/adobe-reader { };
>  
> +  masterpdfeditor = callPackage ../applications/misc/masterpdfeditor {

Ok that fills in the qtbase and qtsvg dependencies, but something is still broken with xcb. It didn't happen with nix-shell.

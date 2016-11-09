From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Wed, 09 Nov 2016 15:42:45 +0000
Message-ID: <20271.rc87216600@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.21d1dc7c5d70@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.21d1dc7c5d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r87216600
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
> @@ -11,7 +11,7 @@ import ./make-test.nix ({ pkgs, ...} : {
>  
>        services.xserver.enable = true;
>  
> -      services.xserver.displayManager.auto.enable = true;
> +      services.xserver.displayManager.enable = "auto"

Missed `;`

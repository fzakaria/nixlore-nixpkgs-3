From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 00:59:15 +0000
Message-ID: <53843.rc356357357@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356357357
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
> @@ -14,6 +14,7 @@ import ./make-test-python.nix ({ pkgs, ...} :
>  
>      services.xserver.enable = true;
>      services.xserver.desktopManager.pantheon.enable = true;
> +    services.xserver.displayManager.defaultSession = "pantheon";

I don't think this one triggered issues, because the module actually sets it.

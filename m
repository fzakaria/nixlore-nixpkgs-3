From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Thu, 11 Jul 2019 12:53:53 +0000
Message-ID: <64570.rc302525611@nixpkgs.nixlore.dev>
In-Reply-To: <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r302525611
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12982,6 +12984,8 @@ in
>  
>    qtkeychain = callPackage ../development/libraries/qtkeychain { };
>  
> +  qtutilities = callPackage ../development/libraries/qtutilities { };

The diff shows that you've added this twice. This will no doubt be problematic.

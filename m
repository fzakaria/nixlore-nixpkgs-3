From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Thu, 24 Sep 2020 01:41:14 +0000
Message-ID: <67643.rc493990316@nixpkgs.nixlore.dev>
In-Reply-To: <67643.rc493989713@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev> <67643.rc493989713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#discussion_r493990316
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23938,6 +23938,14 @@ in
>  
>    chocolateDoom = callPackage ../games/chocolate-doom { };
>  
> +  clonehero-unwrapped = pkgs.callPackage ../games/clonehero { };
> +
> +  clonehero-xdg-wrapper = pkgs.callPackage ../games/clonehero/xdg-wrapper.nix { };
> +
> +  clonehero-fhs-wrapper = pkgs.callPackage ../games/clonehero/fhs-wrapper.nix { };

Probably not, I added them when I was testing the different layers, but I can remove them.

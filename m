From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: init at 0.3.1
Date: Sat, 31 Mar 2018 17:59:35 +0000
Message-ID: <38225.rc178438073@nixpkgs.nixlore.dev>
In-Reply-To: <38225.patch.3fda5528b334@nixpkgs.nixlore.dev>
References: <38225@nixpkgs.nixlore.dev> <38225.patch.3fda5528b334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38225#discussion_r178438073
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9570,7 +9570,7 @@ with pkgs;
>    libantlr3c = callPackage ../development/libraries/libantlr3c {};
>  
>    libaom = callPackage ../development/libraries/libaom { };
> -

Could you remove this diff?

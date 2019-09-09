From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skydive: remove it from nixpkgs
Date: Mon, 09 Sep 2019 12:48:13 +0000
Message-ID: <68355.rc322222837@nixpkgs.nixlore.dev>
In-Reply-To: <68355.patch.636e15507be8@nixpkgs.nixlore.dev>
References: <68355@nixpkgs.nixlore.dev> <68355.patch.636e15507be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68355#discussion_r322222837
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13562,12 +13562,6 @@ in
>      sdnotify-wrapper = callPackage ../os-specific/linux/sdnotify-wrapper { };
>    };
>  
> -  skydive = callPackage ../tools/networking/skydive {

Please add a `throw` to `aliases.nix`. Examples there.

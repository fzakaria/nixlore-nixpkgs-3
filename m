From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edex-ui: init at 2.2.2
Date: Mon, 26 Nov 2018 22:42:38 +0000
Message-ID: <51006.rc236456738@nixpkgs.nixlore.dev>
In-Reply-To: <51006.rc236393703@nixpkgs.nixlore.dev>
References: <51006@nixpkgs.nixlore.dev> <51006.rc236393703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51006#discussion_r236456738
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21997,6 +21997,30 @@ with pkgs;
>  
>    dpkg = callPackage ../tools/package-management/dpkg { };
>  
> +  edex-ui = let

It causes an error regarding infinite recursion, still trying to find a nice way to do that.

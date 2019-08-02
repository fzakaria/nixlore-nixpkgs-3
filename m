From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 02 Aug 2019 16:04:38 +0000
Message-ID: <64047.rc310198274@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc309940536@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc309940536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r310198274
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {
> +    inherit (pkgs) pkgconfig;

Ok so pkgs has a pkgconfig and a pkg-config, and pyhtonPackages has a pkgconfig.

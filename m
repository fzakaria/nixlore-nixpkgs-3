From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: init unstable at version 2017-12-11
Date: Thu, 14 Dec 2017 14:39:05 +0000
Message-ID: <32648.rc156960194@nixpkgs.nixlore.dev>
In-Reply-To: <32648.rc156940129@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev> <32648.rc156940129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648#discussion_r156960194
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19017,6 +19017,12 @@ with pkgs;
>      boost = boost160;
>    };
>  
> +  kicad-unstable = callPackage ../applications/science/electronics/kicad/unstable.nix {

Then I 'll use `pythonPackages.callPackage`for uniformity. Unless you object.
If you object, I propose to also change the others in a separate PR.

From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csscompressor: init at 0.9.4
Date: Mon, 17 Apr 2017 05:07:53 +0000
Message-ID: <24946.rc111706255@nixpkgs.nixlore.dev>
In-Reply-To: <24946.rc111682888@nixpkgs.nixlore.dev>
References: <24946@nixpkgs.nixlore.dev> <24946.rc111682888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24946#discussion_r111706255
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2524,6 +2524,8 @@ in {
>      doCheck = false; # lazy packager
>    };
>  
> +  csscompressor = callPackage ../development/python-modules/csscompressor.nix;

Ah, that's why nox-review said there was nothing to check --- I had assumed it was just because the actual derivation didn't change.

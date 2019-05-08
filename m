From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Wed, 08 May 2019 10:44:34 +0000
Message-ID: <60887.rc282011922@nixpkgs.nixlore.dev>
In-Reply-To: <60887.patch.361c26316479@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.patch.361c26316479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r282011922
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2824,6 +2824,8 @@ in
>  
>    fltrdr = callPackage ../tools/misc/fltrdr { stdenv = gcc8Stdenv; };
>  
> +  fluentbit = callPackage ../tools/misc/fluent-bit { };

Package name should be consisent with folder name, derivation name, and preferably, executable name. `fluent-bit` seems to be the upstream name of this package.

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: 0.016 -> 1.0.0
Date: Wed, 12 Dec 2018 13:19:08 +0000
Message-ID: <51905.rc241009694@nixpkgs.nixlore.dev>
In-Reply-To: <51905.patch.5cbd18af4ea2@nixpkgs.nixlore.dev>
References: <51905@nixpkgs.nixlore.dev> <51905.patch.5cbd18af4ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51905#discussion_r241009694
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5501,6 +5501,8 @@ with pkgs;
>  
>    sstp = callPackage ../tools/networking/sstp {};
>  
> +  strip-nondeterminism = perlPackages.strip-nondeterminism;

`aliases.nix` is just for renaming existing attributes.

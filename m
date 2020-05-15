From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifmetric: init at 0.3
Date: Fri, 15 May 2020 04:44:35 +0000
Message-ID: <79186.rc425563169@nixpkgs.nixlore.dev>
In-Reply-To: <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
References: <79186@nixpkgs.nixlore.dev> <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79186#discussion_r425563169
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26382,4 +26382,5 @@ in
>  
>    btcdeb = callPackage ../applications/blockchains/btcdeb {};
>  
> +  ifmetric = callPackage ../os-specific/linux/ifmetric {};

please attempt to sort, `all-packages` is by no means perfect, but at least we can try to not continue the trend

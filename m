From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-store-gcs-proxy: init at 0.1.0
Date: Thu, 05 Sep 2019 21:28:53 +0000
Message-ID: <68139.rc321491341@nixpkgs.nixlore.dev>
In-Reply-To: <68139.rc321370756@nixpkgs.nixlore.dev>
References: <68139@nixpkgs.nixlore.dev> <68139.rc321370756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68139#discussion_r321491341
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24881,4 +24881,6 @@ in
>  
>    verifpal = callPackage ../tools/security/verifpal {};
>  
> +  nix-store-gcs-proxy = callPackage ../tools/nix/nix-store-gcs-proxy {};

duh. fixed

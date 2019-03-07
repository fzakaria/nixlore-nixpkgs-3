From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Thu, 07 Mar 2019 09:43:47 +0000
Message-ID: <56551.rc263304663@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263074342@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263074342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r263304663
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5616,6 +5616,8 @@ with pkgs;
>  
>    tpm-luks = callPackage ../tools/security/tpm-luks { };
>  
> +  trezorCipherKeyValue = callPackage ../tools/misc/trezorCipherKeyValue { };

This one I can try to do, but I spent 2 days to get it work. I will try do just rename if that will work, then ok

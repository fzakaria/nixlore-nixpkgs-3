From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Fri, 27 Jul 2018 12:29:00 +0000
Message-ID: <44137.rc205757082@nixpkgs.nixlore.dev>
In-Reply-To: <44137.rc205745726@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev> <44137.rc205745726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#discussion_r205757082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9339,6 +9339,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  libgit2_0_27 = callPackage ../development/libraries/git2/0.27.nix {

`go2nix` needs to be re-run to update blsd.

From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Sun, 08 Apr 2018 23:06:46 +0000
Message-ID: <38374.rc179965147@nixpkgs.nixlore.dev>
In-Reply-To: <38374.rc179952367@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev> <38374.rc179952367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#discussion_r179965147
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20509,6 +20509,8 @@ with pkgs;
>  
>    nix-index = callPackage ../tools/package-management/nix-index { };
>  
> +  nixPin = callPackage ../tools/package-management/nix-pin { };

Huh, I thought there was a preference for camelCase. After digging a bit I realise the opposite is true, so I've now amended the commit to make it `nix-pin`.

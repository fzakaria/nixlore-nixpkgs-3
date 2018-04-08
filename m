From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Sun, 08 Apr 2018 16:08:54 +0000
Message-ID: <38374.rc179952367@nixpkgs.nixlore.dev>
In-Reply-To: <38374.patch.a1cf616537c5@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev> <38374.patch.a1cf616537c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#discussion_r179952367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20509,6 +20509,8 @@ with pkgs;
>  
>    nix-index = callPackage ../tools/package-management/nix-index { };
>  
> +  nixPin = callPackage ../tools/package-management/nix-pin { };

Why not `nix-pin` like the project?

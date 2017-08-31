From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 15:56:17 +0000
Message-ID: <28796.rc136375917@nixpkgs.nixlore.dev>
In-Reply-To: <28796.patch.3866caf98dd7@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.patch.3866caf98dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136375917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8105,6 +8105,8 @@ with pkgs;
>  
>    gmime = callPackage ../development/libraries/gmime { };
>  
> +  gmime3 = callPackage ../development/libraries/gmime/3.0.nix { };

Is it incompatible to gmime2? Or does it break applications using gmime2?

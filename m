From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robo3t: added 1.1.1
Date: Thu, 28 Sep 2017 22:20:49 +0000
Message-ID: <29903.rc141750454@nixpkgs.nixlore.dev>
In-Reply-To: <29903.patch.df6b0fbd677a@nixpkgs.nixlore.dev>
References: <29903@nixpkgs.nixlore.dev> <29903.patch.df6b0fbd677a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29903#discussion_r141750454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19040,6 +19040,8 @@ with pkgs;
>  
>    redis-desktop-manager = libsForQt56.callPackage ../applications/misc/redis-desktop-manager { };
>  
> +  robo3t = callPackage ../applications/misc/robo3t { };
> +  
>    robomongo = callPackage ../applications/misc/robomongo { };

Is there a need for the old version?

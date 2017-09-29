From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robo3t: added 1.1.1
Date: Fri, 29 Sep 2017 00:48:35 +0000
Message-ID: <29903.rc141768889@nixpkgs.nixlore.dev>
In-Reply-To: <29903.rc141750454@nixpkgs.nixlore.dev>
References: <29903@nixpkgs.nixlore.dev> <29903.rc141750454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29903#discussion_r141768889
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

Just remove the old package/attribute and add an alias to `pkgs/top-level/aliases.nix` to point to the new name.

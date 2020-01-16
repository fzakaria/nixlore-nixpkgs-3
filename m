From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 23:34:55 +0000
Message-ID: <77787.rc367703937@nixpkgs.nixlore.dev>
In-Reply-To: <77787.rc367700411@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.rc367700411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367703937
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -674,6 +674,8 @@ in {
>  
>    flufl_lock = callPackage ../development/python-modules/flufl/lock.nix { };
>  
> +  fluidasserts = callPackage ../development/python-modules/fluidasserts { };

alright then, I'll make a new review

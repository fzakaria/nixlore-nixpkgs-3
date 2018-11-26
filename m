From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantomatic: init at 0.7
Date: Mon, 26 Nov 2018 18:49:01 +0000
Message-ID: <51064.rc236380830@nixpkgs.nixlore.dev>
In-Reply-To: <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
References: <51064@nixpkgs.nixlore.dev> <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51064#discussion_r236380830
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5032,6 +5032,8 @@ with pkgs;
>  
>    qtikz = libsForQt5.callPackage ../applications/graphics/ktikz { };
>  
> +  quantomatic = callPackage ../applications/science/physics/quantomatic { };

This should probably be further down in the `### APPLICATIONS` section, between `qtscrobbler` and `quassel`

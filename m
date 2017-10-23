From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 23 Oct 2017 18:40:45 +0000
Message-ID: <30552.rc146356822@nixpkgs.nixlore.dev>
In-Reply-To: <30552.rc146356369@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.rc146356369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r146356822
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -257,6 +259,8 @@ in {
>      pythonPackages = self;
>    };
>  
> +  pysc2 = callPackage ../development/python-modules/pysc2 { };

Both. The package comes with scripts for running a machine learning agent as a player in a Starcraft 2 scenario, but it is also a library for creating such an agent.

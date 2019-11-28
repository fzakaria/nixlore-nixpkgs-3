From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 19:38:18 +0000
Message-ID: <74332.rc351913096@nixpkgs.nixlore.dev>
In-Reply-To: <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351913096
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17839,6 +17839,8 @@ in
>  
>    airwave = callPackage ../applications/audio/airwave { };
>  
> +  akira-unstable = callPackage ../applications/graphics/akira/unstable.nix { };

you'll still want `akira/default.nix`. The unstable convention is used when designating that this was cut from master, not at an official release

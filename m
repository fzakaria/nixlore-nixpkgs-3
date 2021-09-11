From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitute: init at 0
Date: Sat, 11 Sep 2021 21:59:49 +0000
Message-ID: <73712.rc706695183@nixpkgs.nixlore.dev>
In-Reply-To: <73712.patch.7914de9b8c9d@nixpkgs.nixlore.dev>
References: <73712@nixpkgs.nixlore.dev> <73712.patch.7914de9b8c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73712#discussion_r706695183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -420,6 +420,8 @@ in
>  
>    srcOnly = args: callPackage ../build-support/src-only args;
>  
> +  substitute = callPackage ../build-support/substitute/substitute.nix { };

Why is this not using default.nix as the filename?

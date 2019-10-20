From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Sun, 20 Oct 2019 18:54:54 +0000
Message-ID: <70973.rc336791610@nixpkgs.nixlore.dev>
In-Reply-To: <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r336791610
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +, levmar
> +}:
>  
>  let
> -  meshlabRev = "d596d7c086c51fbdfb56050f9c30b55dd0286d4c";
> -  vcglibRev = "6c3c940e34327322507c703889f9f1cfa73ab183";
> +  meshlabRev = "25f3d17b1d1d47ddc51179cb955f3027b7638745";
> +  vcglibRev = "910da4c3e310f2e6557bd7a39c4f1529e61573e5";

vgclib looks like a standalone library (used in few other applications) to have its own build derivation, is there a reason to keep it in the same build as meshlab?

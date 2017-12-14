From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: init unstable at version 2017-12-11
Date: Thu, 14 Dec 2017 13:17:03 +0000
Message-ID: <32648.rc156940160@nixpkgs.nixlore.dev>
In-Reply-To: <32648.patch.5e0344dce9ca@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev> <32648.patch.5e0344dce9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648#discussion_r156940160
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19017,6 +19017,12 @@ with pkgs;
>      boost = boost160;
>    };
>  
> +  kicad-unstable = callPackage ../applications/science/electronics/kicad/unstable.nix {
> +    wxGTK = wxGTK30;
> +    boost = boost160;
> +    inherit (pythonPackages) wxPython;

so this can be removed

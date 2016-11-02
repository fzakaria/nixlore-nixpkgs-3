From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ingen: svn 5675 -> unstable 2016-10-29
Date: Wed, 02 Nov 2016 12:34:20 +0000
Message-ID: <20039.rc86130625@nixpkgs.nixlore.dev>
In-Reply-To: <20039.patch.f7b7d860158e@nixpkgs.nixlore.dev>
References: <20039@nixpkgs.nixlore.dev> <20039.patch.f7b7d860158e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20039#discussion_r86130625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9010,6 +9010,7 @@ in
>    lilv-svn = callPackage ../development/libraries/audio/lilv/lilv-svn.nix { };
>  
>    lv2 = callPackage ../development/libraries/audio/lv2 { };
> +  lv2-git = callPackage ../development/libraries/audio/lv2/lv2-git.nix { };

lv2Unstable

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 13:09:37 +0000
Message-ID: <50293.rc233029868@nixpkgs.nixlore.dev>
In-Reply-To: <50293.rc232890673@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.rc232890673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r233029868
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12158,7 +12159,6 @@ with pkgs;
>    lilv = callPackage ../development/libraries/audio/lilv { };
>  
>    lv2 = callPackage ../development/libraries/audio/lv2 { };
> -  lv2Unstable = callPackage ../development/libraries/audio/lv2/unstable.nix { };

Ok I can leave this in.

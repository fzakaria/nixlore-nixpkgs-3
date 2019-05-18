From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g2o: build g2o_viewer, libqglviewer: 2.6.3 -> 2.7.1
Date: Sat, 18 May 2019 16:18:05 +0000
Message-ID: <61655.rc285347745@nixpkgs.nixlore.dev>
In-Reply-To: <61655.patch.f22a56140252@nixpkgs.nixlore.dev>
References: <61655@nixpkgs.nixlore.dev> <61655.patch.f22a56140252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61655#discussion_r285347745
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12771,6 +12767,10 @@ in
>  
>      libopenshot-audio = callPackage ../applications/video/openshot-qt/libopenshot-audio.nix { };
>  
> +    libqglviewer = callPackage ../development/libraries/libqglviewer {

Why not call `libsForQt5.callPackage` directly here?

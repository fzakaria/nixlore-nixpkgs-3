From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:43:03 +0000
Message-ID: <75866.rc359348678@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.e7933ddd87cf@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.e7933ddd87cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359348678
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -8,6 +8,7 @@
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit
>  , colladaSupport ? true, opencollada
>  , enableNumpy ? false, makeWrapper
> +, spaceNavSupport ? true, libspnav

Why default this to true? Are you sure anyone is going to use this?

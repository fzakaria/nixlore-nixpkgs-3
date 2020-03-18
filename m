From: "LeshaInc" <LeshaInc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: add OpenImageDenoise support
Date: Wed, 18 Mar 2020 08:09:19 +0000
Message-ID: <82736.rc394166050@nixpkgs.nixlore.dev>
In-Reply-To: <82736.rc393968558@nixpkgs.nixlore.dev>
References: <82736@nixpkgs.nixlore.dev> <82736.rc393968558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82736#discussion_r394166050
X-GitHub-Login: LeshaInc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -7,6 +7,7 @@
>  , jackaudioSupport ? false, libjack2
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit
>  , colladaSupport ? true, opencollada
> +, denoiseSupport ? true, openimagedenoise

OK. Just wanted to be consistent with other options.

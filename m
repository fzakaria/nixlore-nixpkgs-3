From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Tue, 17 Mar 2020 11:06:51 +0000
Message-ID: <82729.rc393600024@nixpkgs.nixlore.dev>
In-Reply-To: <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev> <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#discussion_r393600024
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -52,7 +53,7 @@ stdenv.mkDerivation {
>    #  ~35 MB in $drivers; watch https://launchpad.net/ubuntu/+source/mesa/+changelog
>    patches = [
>      ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
> -    ./opencl-install-dir.patch
> +    ./opencl.patch

this is missing :)

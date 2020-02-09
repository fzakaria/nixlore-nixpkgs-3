From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:34:41 +0000
Message-ID: <79416.rc376813125@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.f9bc083256e4@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.f9bc083256e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376813125
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpm-ostree/default.nix b/pkgs/tools/misc/rpm-ostree/default.nix
> @@ -60,7 +114,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "A hybrid image/package system. It uses OSTree as an image format, and uses RPM as a component model";
> -    homepage = https://rpm-ostree.readthedocs.io/en/latest/;
> +    homepage = "https://rpm-ostree.readthedocs.io/en/latest/";

I just want to note this package is nowhere in the dependency tree, and @copumpkin hasn't contributed updates to it for a long while https://github.com/NixOS/nixpkgs/commit/f35ab9c2f814e88986ce8ed2b21728d96e71b784#diff-201e050d13988f27cdd42d11e1d9979c. Do you have any use for it? I certainly don't and don't really care to continue maintaining it.

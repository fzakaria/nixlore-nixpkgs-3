From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:48:08 +0000
Message-ID: <79416.rc376814138@nixpkgs.nixlore.dev>
In-Reply-To: <79416.rc376813125@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.rc376813125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376814138
X-GitHub-Login: jtojnar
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

Last time I talked to them, they told me they no longer use it. But it still felt like an useful thing to keep, if only to have more coverage to see if ostree broke.

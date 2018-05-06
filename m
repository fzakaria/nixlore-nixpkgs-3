From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: 2017-SP2 -> 2018-SP2, remove gstreamer
Date: Sun, 06 May 2018 11:52:26 +0000
Message-ID: <40020.rc186287840@nixpkgs.nixlore.dev>
In-Reply-To: <40020.patch.80ea03ee79e6@nixpkgs.nixlore.dev>
References: <40020@nixpkgs.nixlore.dev> <40020.patch.80ea03ee79e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40020#discussion_r186287840
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
> @@ -54,12 +85,12 @@ stdenv.mkDerivation {
>    src = requireFile {
>      name = "draftSight.deb";
>      url = "https://www.3ds.com/?eID=3ds_brand_download&uid=41&pidDown=13426&L=0";

ArchLinux is using the following URL: http://dl-ak.solidworks.com/nonsecure/$pkgname/$pkgver/draftSight.rpm, see: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=draftsight#n32 might be a better choice as it includes the version.

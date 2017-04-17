From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix linux-4.8 patch sha
Date: Mon, 17 Apr 2017 15:08:26 +0000
Message-ID: <24969.rc111755300@nixpkgs.nixlore.dev>
In-Reply-To: <24969.rc111754311@nixpkgs.nixlore.dev>
References: <24969@nixpkgs.nixlore.dev> <24969.rc111754311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24969#discussion_r111755300
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation {
>      (fetchpatch {
>        name = "linux-4.8.patch";
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/004-linux48.patch?h=broadcom-wl-dkms";

Yeah, lets avoid having to do this over and over again ;-) Thanks for the stable link!

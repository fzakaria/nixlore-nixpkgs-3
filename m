From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Thu, 17 Jan 2019 08:31:48 +0000
Message-ID: <53760.rc248576586@nixpkgs.nixlore.dev>
In-Reply-To: <53760.rc248374934@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev> <53760.rc248374934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760#discussion_r248576586
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
>      "MAN3DIR=$(man)/share/man/man3"
>      "MAN5DIR=$(man)/share/man/man5"
>      "MAN8DIR=$(man)/share/man/man8"
> -    "PYSITEDIR=$(py)/${python.sitePackages}"

Oh, yeah, thanks! Will fix this in the next push.

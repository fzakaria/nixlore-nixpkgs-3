From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.4.1 -> 1.4.1+git2017-06-12
Date: Tue, 29 Aug 2017 23:51:39 +0000
Message-ID: <28651.rc135940788@nixpkgs.nixlore.dev>
In-Reply-To: <28651.patch.4f3b8c5e7c16@nixpkgs.nixlore.dev>
References: <28651@nixpkgs.nixlore.dev> <28651.patch.4f3b8c5e7c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28651#discussion_r135940788
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -27,6 +27,5 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      license = licenses.gpl2;
>      homepage = http://www.displaylink.com/;
> -    broken = !versionAtLeast kernel.version "3.16";

This version fails on our 3.x kernls.

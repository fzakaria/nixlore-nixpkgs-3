From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 03 Feb 2020 18:47:44 +0000
Message-ID: <66528.rc374274890@nixpkgs.nixlore.dev>
In-Reply-To: <66528.rc374266588@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.rc374266588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r374274890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/sharutils/default.nix b/pkgs/tools/archivers/sharutils/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>        url = "https://sources.debian.org/data/main/s/sharutils/1:4.15.2-2+deb9u1/debian/patches/01-fix-heap-buffer-overflow-cve-2018-1000097.patch";
>        sha256 = "19g0sxc8g79aj5gd5idz5409311253jf2q8wqkasf0handdvsbxx";
>      })
> +    (fetchurl {

Same as https://github.com/NixOS/nixpkgs/pull/66528#discussion_r374265548 (so that the same discussion isn't split to two places)

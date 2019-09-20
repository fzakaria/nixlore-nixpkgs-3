From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Fri, 20 Sep 2019 15:12:55 +0000
Message-ID: <69046.rc326676423@nixpkgs.nixlore.dev>
In-Reply-To: <69046.rc326455218@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev> <69046.rc326455218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#discussion_r326676423
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
> @@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libjpeg libtiff librsvg libiconv ];

I wanted to do code changes after adopting a package, to be "by maintainer".
Done.

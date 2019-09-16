From: "luc-tielen" <luc-tielen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 20:23:37 +0000
Message-ID: <68935.rc324868483@nixpkgs.nixlore.dev>
In-Reply-To: <68935.rc324866328@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.rc324866328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324868483
X-GitHub-Login: luc-tielen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch b/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch
> @@ -0,0 +1,27 @@
> +From deaae6eddef5186bfd0e42e2c3ced39e26afa4d6 Mon Sep 17 00:00:00 2001

I created it by taking the diff from 3.2.4 up to now which contains fixes for ghc8.8.x, but has not been released yet.. idk how/where to submit a patch like this to, so some help would be nice 😅

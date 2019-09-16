From: "luc-tielen" <luc-tielen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 21:07:36 +0000
Message-ID: <68935.rc324886288@nixpkgs.nixlore.dev>
In-Reply-To: <68935.rc324866328@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.rc324866328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324886288
X-GitHub-Login: luc-tielen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch b/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch
> @@ -0,0 +1,27 @@
> +From deaae6eddef5186bfd0e42e2c3ced39e26afa4d6 Mon Sep 17 00:00:00 2001

Nope, doesnt work:
```
Preprocessing executable 'alex' for alex-3.2.4..
Setup: The program 'alex' is required but it could not be found
```
Will have to continue with this PR tomorrow.

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Fri, 15 Jun 2018 22:04:50 +0000
Message-ID: <42080.rc195872488@nixpkgs.nixlore.dev>
In-Reply-To: <42080.patch.04e4733b8cff@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev> <42080.patch.04e4733b8cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#discussion_r195872488
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
> @@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
>      ${python.interpreter} build.py --system-libclang --clang-completer --system-boost
>    '';
>  
> -  patches = [ ./dont-symlink-clang.patch ];

From what I can tell the patch isn't necessary anymore.

From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadlibrary: init at 2551be
Date: Wed, 24 May 2017 22:19:40 +0000
Message-ID: <26074.rc118379090@nixpkgs.nixlore.dev>
In-Reply-To: <26074.rc118377595@nixpkgs.nixlore.dev>
References: <26074@nixpkgs.nixlore.dev> <26074.rc118377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26074#discussion_r118379090
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loadlibrary/default.nix b/pkgs/tools/misc/loadlibrary/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchurl, cabextract, glibc_multi, fetchFromGitHub, readline, stdenv_32bit }:
> +
> +stdenv_32bit.mkDerivation {

Ok, i ment comment in package, like 

```
# this package requires libc6-i386
```

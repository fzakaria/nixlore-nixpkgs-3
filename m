From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: newer git rev, build extra binaries
Date: Sun, 27 Nov 2016 08:31:01 +0000
Message-ID: <20724.rc89685313@nixpkgs.nixlore.dev>
In-Reply-To: <20724.patch.c4650769f53c@nixpkgs.nixlore.dev>
References: <20724@nixpkgs.nixlore.dev> <20724.patch.c4650769f53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20724#discussion_r89685313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchFromGitHub }:
> +{ stdenv, fetchFromGitHub
> +, parted, udev
> +}:
>  
>  stdenv.mkDerivation rec {
>    name = "f3-${version}";

this should be then also rewritten as:

```
f3-unstable-2016-11-16
```

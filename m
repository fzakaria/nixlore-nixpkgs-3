From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiff3: 1.7.x -> 1.8.1
Date: Sat, 18 May 2019 02:21:13 +0000
Message-ID: <61623.rc285325725@nixpkgs.nixlore.dev>
In-Reply-To: <61623.patch.c978bb04ddd7@nixpkgs.nixlore.dev>
References: <61623@nixpkgs.nixlore.dev> <61623.patch.c978bb04ddd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61623#discussion_r285325725
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
> @@ -1,35 +1,18 @@
>  {
> -  mkDerivation, lib, fetchgit, fetchpatch,
> +  mkDerivation, lib, fetchurl, # fetchgit, fetchpatch,

Is there value to leaving in commented-out parameters?

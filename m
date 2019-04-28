From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate python3 docs
Date: Sun, 28 Apr 2019 07:23:04 +0000
Message-ID: <57009.rc279181183@nixpkgs.nixlore.dev>
In-Reply-To: <57009.patch.760df4b15323@nixpkgs.nixlore.dev>
References: <57009@nixpkgs.nixlore.dev> <57009.patch.760df4b15323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57009#discussion_r279181183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
> @@ -3,10 +3,10 @@
>  { stdenv, fetchurl, lib }:
>  
>  stdenv.mkDerivation rec {
> -  name = "python27-docs-html-2.7.3";
> +  name = "python27-docs-html-2.7.16";

Would be good to pick up version info from the `python27.version` attribute

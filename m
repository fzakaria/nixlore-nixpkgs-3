From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0x0: init at 2018-06-24
Date: Sat, 09 Mar 2019 18:58:20 +0000
Message-ID: <57135.rc264010417@nixpkgs.nixlore.dev>
In-Reply-To: <57135.patch.582374ea9edb@nixpkgs.nixlore.dev>
References: <57135@nixpkgs.nixlore.dev> <57135.patch.582374ea9edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57135#discussion_r264010417
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/0x0/default.nix b/pkgs/tools/misc/0x0/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, pkgs, xsel, curl, fetchFromGitLab, makeWrapper}:
> +
> +stdenv.mkDerivation rec {
> +  name = "0x0-${version}";
> +  version = "1.0";

I wouldn't call that 1.0, to be honest; something date-based is probably more suitable.

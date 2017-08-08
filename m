From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencore-amr init at 0.1.5
Date: Tue, 08 Aug 2017 07:28:44 +0000
Message-ID: <28034.rc131839015@nixpkgs.nixlore.dev>
In-Reply-To: <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev> <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034#discussion_r131839015
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopencore/default.nix b/pkgs/development/libraries/libopencore/default.nix
> @@ -0,0 +1,16 @@
> +{stdenv, fetchurl}:

A nitpick, but spaces are the preferred style: `{ stdenv, fetchurl }`

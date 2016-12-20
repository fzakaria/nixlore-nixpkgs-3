From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: use lower mutagen version
Date: Tue, 20 Dec 2016 21:10:16 +0000
Message-ID: <21313.rc93325974@nixpkgs.nixlore.dev>
In-Reply-To: <21313.patch.885914a8811b@nixpkgs.nixlore.dev>
References: <21313@nixpkgs.nixlore.dev> <21313.patch.885914a8811b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21313#discussion_r93325974
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, python2Packages, fetchurl, gettext
> +{ stdenv, python2Packages, fetchurl, gettext, fetchpatch

Leftover artifact from development,?

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: enable on darwin
Date: Thu, 30 Jan 2020 00:34:00 +0000
Message-ID: <78758.rc372706222@nixpkgs.nixlore.dev>
In-Reply-To: <78758.patch.581f28ef3c9b@nixpkgs.nixlore.dev>
References: <78758@nixpkgs.nixlore.dev> <78758.patch.581f28ef3c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78758#discussion_r372706222
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -1,4 +1,4 @@
> -{ mkDerivation, lib, fetchFromGitHub, qmake, qttools }:
> +{ stdenv, mkDerivation, lib, fetchFromGitHub, qmake, qttools }:

We already take the `lib`.

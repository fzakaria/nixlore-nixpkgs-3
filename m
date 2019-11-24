From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refresh LinPhone ecosystem
Date: Sun, 24 Nov 2019 19:11:42 +0000
Message-ID: <74043.rc349940969@nixpkgs.nixlore.dev>
In-Reply-To: <74043.patch.b1a24b2118a1@nixpkgs.nixlore.dev>
References: <74043@nixpkgs.nixlore.dev> <74043.patch.b1a24b2118a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74043#discussion_r349940969
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bctoolbox/default.nix b/pkgs/development/libraries/bctoolbox/default.nix
> @@ -1,19 +1,23 @@
> -{stdenv, fetchFromGitHub, cmake, mbedtls, bcunit, srtp}:

`srtp` is now broken, and `bcg729` replaces it?

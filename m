From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Octave HG version, use with purePackages.octave
Date: Sat, 08 Apr 2017 15:51:13 +0000
Message-ID: <24520.rc110521132@nixpkgs.nixlore.dev>
In-Reply-To: <24520.patch.250ddfe1a213@nixpkgs.nixlore.dev>
References: <24520@nixpkgs.nixlore.dev> <24520.patch.250ddfe1a213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24520#discussion_r110521132
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, gfortran, readline, ncurses, perl, flex, texinfo, qhull

I think current default build does build info files — do you mean that it doesn't need `texinfo` for building them?

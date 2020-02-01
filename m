From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mons
Date: Sat, 01 Feb 2020 10:04:30 +0000
Message-ID: <79000.rc373771365@nixpkgs.nixlore.dev>
In-Reply-To: <79000.patch.506045e8c271@nixpkgs.nixlore.dev>
References: <79000@nixpkgs.nixlore.dev> <79000.patch.506045e8c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79000#discussion_r373771365
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mons/default.nix b/pkgs/tools/misc/mons/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, help2man, xrandr }:
> +
> +stdenv.mkDerivation rec {
> +    pname = "mons";

we use two-space indents in nixpkgs

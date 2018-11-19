From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 23:04:56 +0000
Message-ID: <50747.rc234815597@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r234815597
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/WavePack/default.nix b/pkgs/development/libraries/WavePack/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, autoreconfHook, fetchgit }:
> +stdenv.mkDerivation rec {
> +  name = "WavePack-${version}";
> +  version = "5.1.0";
> +
> +  src = fetchgit {

use `fetchFromGitHub` instead

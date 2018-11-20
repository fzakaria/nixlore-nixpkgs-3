From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 16:56:57 +0000
Message-ID: <50747.rc235086695@nixpkgs.nixlore.dev>
In-Reply-To: <50747.rc234814417@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.rc234814417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235086695
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/WavePack/default.nix b/pkgs/development/libraries/WavePack/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, autoreconfHook, fetchgit }:
> +stdenv.mkDerivation rec {
> +  name = "WavePack-${version}";

"wavpack" ends up already in nixpkgs. I'll drop this commit then.

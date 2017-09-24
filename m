From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Sun, 24 Sep 2017 23:15:40 +0000
Message-ID: <29755.rc140670623@nixpkgs.nixlore.dev>
In-Reply-To: <29755.patch.0395a0d10bd1@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev> <29755.patch.0395a0d10bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#discussion_r140670623
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchsvn, perl, zlib, bzip2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "Routino-${version}";

Lowercase routino? (Possible typo?) If not sorry for the noise.

From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors.nix: add alsa-project.org for alsa
Date: Tue, 09 Jul 2019 19:09:46 +0000
Message-ID: <64541.rc301749219@nixpkgs.nixlore.dev>
In-Reply-To: <64541.patch.14a7161fa594@nixpkgs.nixlore.dev>
References: <64541@nixpkgs.nixlore.dev> <64541.patch.14a7161fa594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64541#discussion_r301749219
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -409,9 +409,10 @@ rec {
> [...]
> -     http://alsa.cybermirror.org/
> -     http://www.mirrorservice.org/sites/ftp.alsa-project.org/pub/
> -     http://alsa.mirror.fr/
> +    https://www.alsa-project.org/files/pub/
> +    ftp://ftp.alsa-project.org/pub/
> +    http://alsa.cybermirror.org/
> +    http://www.mirrorservice.org/sites/ftp.alsa-project.org/pub/
> +    http://alsa.mirror.fr/

Other lines are changed because I fixed the 3-space indent to match the 2-space indent used elsewhere in this file.

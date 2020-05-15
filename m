From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Fri, 15 May 2020 09:12:20 +0000
Message-ID: <87821.rc425670727@nixpkgs.nixlore.dev>
In-Reply-To: <87821.patch.42232493a378@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev> <87821.patch.42232493a378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#discussion_r425670727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
> @@ -12,6 +12,7 @@ finalImageTag=
>  hashType=$NIX_HASH_ALGO
>  hashFormat=$hashFormat
>  format=nix
> +skopeoCmd="skopeo --insecure-policy --tmpdir=/tmp"

see above

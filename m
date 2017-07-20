From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Thu, 20 Jul 2017 17:09:50 +0000
Message-ID: <27522.rc128575412@nixpkgs.nixlore.dev>
In-Reply-To: <27522.patch.c25199f6973d@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev> <27522.patch.c25199f6973d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#discussion_r128575412
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -39,7 +39,6 @@ tryDownload() {
>            curlexit=$?;
>         fi
>      done
> -    stopNest

Does anyone know why these were unbalanced to begin with?

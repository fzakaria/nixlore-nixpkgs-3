From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce the primesieve package
Date: Mon, 04 Feb 2019 12:15:25 +0000
Message-ID: <55196.rc253446523@nixpkgs.nixlore.dev>
In-Reply-To: <55196.rc253446075@nixpkgs.nixlore.dev>
References: <55196@nixpkgs.nixlore.dev> <55196.rc253446075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55196#discussion_r253446523
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1196,4 +1196,7 @@ self: super: {
>    beam-migrate = appendPatch super.beam-migrate ./patches/beam-migrate-fix-ghc-8.6.x-build.patch;
>    beam-postgres = appendPatch super.beam-postgres ./patches/beam-postgres-fix-ghc-8.6.x-build.patch;
>    beam-sqlite = appendPatch super.beam-sqlite ./patches/beam-sqlite-fix-ghc-8.6.x-build.patch;
> +
> +  # https://github.com/sighingnow/computations/pull/1
> +  primesieve = appendPatch super.primesieve ./patches/primesieve-fix-external-libraries.patch;

Please download that patch from the github pull request rather than checking it into our repository directly.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: Add minimal benchDepends support
Date: Tue, 28 Feb 2017 07:02:40 +0000
Message-ID: <23235.rc103388046@nixpkgs.nixlore.dev>
In-Reply-To: <23235.patch.fdd9d7fe4c18@nixpkgs.nixlore.dev>
References: <23235@nixpkgs.nixlore.dev> <23235.patch.fdd9d7fe4c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23235#discussion_r103388046
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -38,6 +39,7 @@
>  , passthru ? {}
>  , pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? []
> +, benchDepends ? []

As mentioned elsewhere, this option should be called "benchmarkDepends", IMHO, for consistency.

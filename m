From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: Add minimal benchDepends support
Date: Tue, 28 Feb 2017 09:19:22 +0000
Message-ID: <23235.rc103408091@nixpkgs.nixlore.dev>
In-Reply-To: <23235.rc103388046@nixpkgs.nixlore.dev>
References: <23235@nixpkgs.nixlore.dev> <23235.rc103388046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23235#discussion_r103408091
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -38,6 +39,7 @@
>  , passthru ? {}
>  , pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? []
> +, benchDepends ? []

gotcha, I'll open another PR.

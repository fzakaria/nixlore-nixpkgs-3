From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Thu, 21 Feb 2019 07:35:34 +0000
Message-ID: <53748.rc258807504@nixpkgs.nixlore.dev>
In-Reply-To: <53748.r206156439@nixpkgs.nixlore.dev>
References: <53748@nixpkgs.nixlore.dev> <53748.r206156439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53748#discussion_r258807504
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -54,7 +53,6 @@ self: super: {
>    hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
>    http-api-data = doJailbreak super.http-api-data;
>    persistent-sqlite = dontCheck super.persistent-sqlite;
> -  psqueues = dontCheck super.psqueues;    # won't cope with QuickCheck 2.12.x

ditto

From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: 26.0.1 -> 26.1
Date: Wed, 16 Dec 2026 16:55:53 +0000
Message-ID: <603248.rc4949780507@nixpkgs.nixlore.dev>
In-Reply-To: <603248.patch.0827878fec4b@nixpkgs.nixlore.dev>
References: <603248@nixpkgs.nixlore.dev> <603248.patch.0827878fec4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603248#discussion_r4949780507
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216165553.mBu6KFBDcjUzM23VnF6igibUbkXNPtw6vMVyHvE2HOg@z>

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -79,13 +92,18 @@ buildPythonPackage (finalAttrs: {
> [...]
>      pytest-benchmark
>      pytest-mock
>      pytest-dependency
>      util-linux
>      py-netgear-plus
>    ];
>  
> +  disabledTestPahs = [

Should be removed, no longer required.

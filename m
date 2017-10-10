From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 0.22.1 -> 0.24.1
Date: Tue, 10 Oct 2017 05:55:18 +0000
Message-ID: <30266.rc143635239@nixpkgs.nixlore.dev>
In-Reply-To: <30266.patch.274f71e18cb1@nixpkgs.nixlore.dev>
References: <30266@nixpkgs.nixlore.dev> <30266.patch.274f71e18cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30266#discussion_r143635239
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -105,6 +105,16 @@ in {
>  
>    aenum = callPackage ../development/python-modules/aenum { };
>  
> +  affinity = buildPythonPackage rec {

See the header of this file and the Nixpkgs manual for contributing Python packages.

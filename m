From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 21:08:42 +0000
Message-ID: <83888.rc401216517@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc401183218@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc401183218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401216517
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
> @@ -0,0 +1,91 @@
> +{ pkgsFun ? import ../..

I suppose this was used in conjunction with Hydra to test this PR. It's still worth keeping although its not release `*alternatives` but blas only.

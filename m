From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Thu, 02 Apr 2020 21:06:25 +0000
Message-ID: <83888.rc402596555@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc401183218@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc401183218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r402596555
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
> @@ -0,0 +1,91 @@
> +{ pkgsFun ? import ../..

Yes - mainly to test that everything works. It certainly doesn't have to be included, but may help if we ever want to make a jobset to test this stuff.

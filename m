From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: 0.3.4 -> 0.3.5, rework a bit
Date: Thu, 31 Jan 2019 05:11:25 +0000
Message-ID: <53972.c459217926@nixpkgs.nixlore.dev>
In-Reply-To: <53972@nixpkgs.nixlore.dev>
References: <53972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53972#issuecomment-459217926
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW #54886 conflicts with this, I resolved it in my tree with this result: https://github.com/dtzWill/nixpkgs/blob/1c5bfc30a7fcf22138adb8f8441d2c40dda201e1/pkgs/development/libraries/science/math/openblas/default.nix

Quick notes about what was done and why: https://github.com/dtzWill/nixpkgs/commit/1c5bfc30a7fcf22138adb8f8441d2c40dda201e1

Thought I'd share for whoever/whenever master and staging get merged.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 14:14:51 +0000
Message-ID: <42807.rc209456793@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.4f1cfbead17d@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.4f1cfbead17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r209456793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/mxnet/default.nix b/pkgs/applications/science/machine-learning/mxnet/default.nix
> @@ -2,39 +2,40 @@
>  , opencv, gtest, openblas, liblapack

Remove `liblapack` here as well.

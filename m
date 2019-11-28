From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Thu, 28 Nov 2019 07:08:27 +0000
Message-ID: <74274.c559369628@nixpkgs.nixlore.dev>
In-Reply-To: <74274@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#issuecomment-559369628
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could tweak the `EIGEN_FLAGS` environment variable on Aarch64 (see: <https://github.com/owlbarn/eigen/blob/068a74666322f575e32795ee9290b92a30e4a123/eigen/dune#L4-L6>). Currently build fails with:

> gcc: error: unrecognized command line option '-mfpmath=sse'

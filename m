From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildOcaml` in `nix-shell` results in error about mkdir
Date: Sat, 15 Dec 2018 04:12:37 +0000
Message-ID: <51658.c447535642@nixpkgs.nixlore.dev>
In-Reply-To: <51658@nixpkgs.nixlore.dev>
References: <51658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51658#issuecomment-447535642
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other language envs, they all use some variant of `stdenv.mkDerivation`. But ocaml has buildOcaml so I thought it would be used. I'm now using buildDunePackage in https://github.com/MatrixAI/OCaml-Demo

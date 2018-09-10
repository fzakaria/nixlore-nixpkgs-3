From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe-money: Fix dependencies for safe-money-*
Date: Mon, 10 Sep 2018 11:52:05 +0000
Message-ID: <46479.c419886118@nixpkgs.nixlore.dev>
In-Reply-To: <46479@nixpkgs.nixlore.dev>
References: <46479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46479#issuecomment-419886118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46479&attempt_id=0b784182-665c-437e-9c92-e3a82e20454d)

Attempted: haskellPackages.safe-money-aeson, haskellPackages.safe-money-store, haskellPackages.safe-money-cereal, haskellPackages.safe-money-serialise, haskellPackages.safe-money-xmlbf

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xc8z61swgl8bffw64gjykvs9k3wk8nr-safe-money-xmlbf-0.1/lib
patching script interpreter paths in /nix/store/8xc8z61swgl8bffw64gjykvs9k3wk8nr-safe-money-xmlbf-0.1
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gw1xrg99fqzfbl3s35c0kx0xc6b2figc-safe-money-xmlbf-0.1-doc
/nix/store/5klfdkrpmjhdj0y2yh25rzyqdfsb9f6c-safe-money-aeson-0.1
/nix/store/5jsc2zbm0wki5033srbkdvpr5a0pihww-safe-money-store-0.1
/nix/store/jmglal32ynkd3bw5lz12x1p1b0dqqsy1-safe-money-cereal-0.1
/nix/store/ksirjjh719nnvbp10s73qd0q6yp9hj5q-safe-money-serialise-0.1
/nix/store/8xc8z61swgl8bffw64gjykvs9k3wk8nr-safe-money-xmlbf-0.1
```

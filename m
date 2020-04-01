From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bank-holidays-england: unbroken
Date: Wed, 01 Apr 2020 16:50:34 +0000
Message-ID: <84001.r385769610@nixpkgs.nixlore.dev>
In-Reply-To: <84001@nixpkgs.nixlore.dev>
References: <84001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84001#pullrequestreview-385769610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
while evaluating the attribute 'buildInputs' of the derivation 'matterhorn-50200.8.0' at /home/jon/.cache/nixpkgs-review/pr-84001/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'brick-skylighting-0.3' at /home/jon/.cache/nixpkgs-review/pr-84001/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating 'getOutput' at /home/jon/.cache/nixpkgs-review/pr-84001/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /home/jon/.cache/nixpkgs-review/pr-84001/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:156:17, called from undefined position:
attribute 'brick_0_52_1' missing, at /home/jon/.cache/nixpkgs-review/pr-84001/nixpkgs/pkgs/development/haskell-modules/configuration-common.nix:1472:15
```

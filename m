From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 07:25:26 +0000
Message-ID: <46103.c418992677@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418992677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46103&attempt_id=c2c344d6-d4b9-4c97-9e02-da88fbc1811d)

Attempted: haskellPackages.tensorflow-mnist

Partial log (click to expand)
```
not in the system search path.
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/csdn5ah2dry8k8l3g6mxzaa9njkyg4dd-tensorflow-mnist-0.1.0.0/lib  /nix/store/csdn5ah2dry8k8l3g6mxzaa9njkyg4dd-tensorflow-mnist-0.1.0.0/bin
patching script interpreter paths in /nix/store/csdn5ah2dry8k8l3g6mxzaa9njkyg4dd-tensorflow-mnist-0.1.0.0
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pv261j64n6wi5kfjc0azyh3nwwdcc4ma-tensorflow-mnist-0.1.0.0-data
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/17gml5pz7cmibflqphfy6pn3bcwqvbrh-tensorflow-mnist-0.1.0.0-doc
/nix/store/csdn5ah2dry8k8l3g6mxzaa9njkyg4dd-tensorflow-mnist-0.1.0.0
```

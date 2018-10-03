From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 0.28.1 -> 0.29.0
Date: Wed, 03 Oct 2018 20:33:59 +0000
Message-ID: <47765.c426791473@nixpkgs.nixlore.dev>
In-Reply-To: <47765@nixpkgs.nixlore.dev>
References: <47765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47765#issuecomment-426791473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47765&attempt_id=bd2c0f92-2b4b-4735-bf4a-8531b9779066)

Attempted: minikube

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aq72ypdn28p1bq2njwk8vc1n7qs0qwjs-minikube-0.29.0-bin
shrinking /nix/store/aq72ypdn28p1bq2njwk8vc1n7qs0qwjs-minikube-0.29.0-bin/bin/minikube
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq72ypdn28p1bq2njwk8vc1n7qs0qwjs-minikube-0.29.0-bin/bin
patching script interpreter paths in /nix/store/aq72ypdn28p1bq2njwk8vc1n7qs0qwjs-minikube-0.29.0-bin
checking for references to /build in /nix/store/aq72ypdn28p1bq2njwk8vc1n7qs0qwjs-minikube-0.29.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
```

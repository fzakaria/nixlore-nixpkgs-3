From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Wed, 10 Jan 2018 15:25:33 +0000
Message-ID: <33679.r87871988@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#pullrequestreview-87871988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
cannot build derivation ‘/nix/store/jj1aavm25zmhlr7zrhgs3h5psjbgvq0n-nixos-system-server-18.03.git.4017d65.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/kzm86y61kwkfa2rji5k8i8rib6n2d7ly-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nl2mic9v5j39k8zk5lylszprxmhnyz25-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/12n8fw341w73k5i6yppvv8k5amlm0m4c-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/9iw3xmbp8545xbqgi23hmvhcbmxwwbxx-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/4c4xc3wia3dsz60r8c6gqyhbp7akfli4-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/c4i4n29nilhmhvfqv7llf2gn9gjw3znz-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/5cjcpjahf6ac7cysjlz2jqj6m3pskyw3-nixos-test-driver-deluge.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/7h9dcpb85drrpzia4ibpcs7fanj7k714-vm-test-run-deluge.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7h9dcpb85drrpzia4ibpcs7fanj7k714-vm-test-run-deluge.drv’ failed
```

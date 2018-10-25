From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-index: backport version bump and build fix
Date: Thu, 25 Oct 2018 16:30:42 +0000
Message-ID: <49109.c433119103@nixpkgs.nixlore.dev>
In-Reply-To: <49109@nixpkgs.nixlore.dev>
References: <49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49109#issuecomment-433119103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49109&attempt_id=c208b419-2bbc-47e1-a03f-d9eb9c769915)

Attempted: nix-index

Partial log (click to expand)
```
install: creating uninstall script at /nix/store/9ywps85d8gs2s1psc1xgryznp3vdr453-rustc-1.27.0/lib/rustlib/uninstall.sh
install: installing component 'rust-std-aarch64-unknown-linux-gnu'

    std is standing at the ready.

Dist rustc stage2 (aarch64-unknown-linux-gnu)
building of '/nix/store/rwb91dpm4xqsd8y36kdcphj18qvxp8ws-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qim5nqxr7bwxiqmfmbn3n1sgrk2bdzlp-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gndq8qqr6srl32ylcpjrgmss8rmgdr96-nix-index-0.1.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/gndq8qqr6srl32ylcpjrgmss8rmgdr96-nix-index-0.1.2.drv' failed
```

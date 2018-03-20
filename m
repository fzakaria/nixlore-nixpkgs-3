From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.38 -> 1.12.39; goffice: 0.10.38 -> 0.10.39
Date: Tue, 20 Mar 2018 11:03:26 +0000
Message-ID: <37420.c374557524@nixpkgs.nixlore.dev>
In-Reply-To: <37420@nixpkgs.nixlore.dev>
References: <37420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37420#issuecomment-374557524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37420&attempt_id=f0d2d9e4-7443-4c18-9399-f69982cf8d76)

Attempted: gnumeric

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4bf2xiaxvk4vpinrri2mc2vkdlm5xi6s-goffice-0.10.39.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9m843nlahfvzxpcqhxqy1qb5cz6jwa5a-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wsgyalfxylcxbs6nlf4kd7p9cvxc1f1b-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j3aakq0s7chhdk2f3acxxjb20fjl9hhq-gnumeric-1.12.39.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j3aakq0s7chhdk2f3acxxjb20fjl9hhq-gnumeric-1.12.39.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] gitea: 1.3.3 -> 1.4.3 (security + bug fixes)
Date: Mon, 23 Jul 2018 11:03:16 +0000
Message-ID: <44005.c407020296@nixpkgs.nixlore.dev>
In-Reply-To: <44005@nixpkgs.nixlore.dev>
References: <44005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44005#issuecomment-407020296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44005&attempt_id=79f80d99-5a97-4d4a-be28-405cb8b70b0f)

Attempted: gitea

Partial log (click to expand)
```
/private/tmp/nix-build-gitea-1.4.3.drv-0
post-installation fixup
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/by38v6jkkfb55xj9a9q9y0win9rlwni1-gitea-1.4.3-bin/bin
patching script interpreter paths in /nix/store/by38v6jkkfb55xj9a9q9y0win9rlwni1-gitea-1.4.3-bin
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ibl6hdpvbc4md2m02whaxxl519281pi7-gitea-1.4.3
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/63mz27siza64nq9rp8q6lp67a58i0dz2-gitea-1.4.3-data
/nix/store/by38v6jkkfb55xj9a9q9y0win9rlwni1-gitea-1.4.3-bin
```

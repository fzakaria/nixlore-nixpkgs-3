From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-gc: init at 0.1.6
Date: Sun, 23 Sep 2018 13:54:44 +0000
Message-ID: <44968.c423818267@nixpkgs.nixlore.dev>
In-Reply-To: <44968@nixpkgs.nixlore.dev>
References: <44968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44968#issuecomment-423818267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44968&attempt_id=cf5eb4e8-409a-49d4-ba66-4c845955fb9b)

Attempted: wasm-gc

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6
shrinking /nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6/bin/wasm-gc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6/bin
patching script interpreter paths in /nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6
checking for references to /build in /nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6...
/nix/store/12ljq7nww9gkh1gs5zy3802wv5v63j3w-wasm-gc-0.1.6
```

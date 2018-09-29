From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Sat, 29 Sep 2018 01:58:05 +0000
Message-ID: <47381.c425606685@nixpkgs.nixlore.dev>
In-Reply-To: <47381@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#issuecomment-425606685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47381&attempt_id=a0935d5b-d4e3-4863-8fde-cd097ac6efee)

Attempted: boohu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin
shrinking /nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin/bin
patching script interpreter paths in /nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin
checking for references to /build in /nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/9bmc8h9a7k6h3i910l4qv1rm45ghkmag-boohu-0.10.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 0.11.2 -> 1.0.3
Date: Mon, 17 Sep 2018 13:27:39 +0000
Message-ID: <46780.c422015573@nixpkgs.nixlore.dev>
In-Reply-To: <46780@nixpkgs.nixlore.dev>
References: <46780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46780#issuecomment-422015573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46780&attempt_id=c3a9584e-10b2-45e1-ac7d-e41135872076)

Attempted: vale

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin
shrinking /nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin/bin/vale
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin/bin
patching script interpreter paths in /nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin
checking for references to /build in /nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/pg0g0l5zfa2cyldx8s57a033ln03bmvy-vale-1.0.3-bin
```

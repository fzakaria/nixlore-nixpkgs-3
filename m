From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: init at 1.8.0
Date: Mon, 01 Oct 2018 21:52:12 +0000
Message-ID: <47605.c426075954@nixpkgs.nixlore.dev>
In-Reply-To: <47605@nixpkgs.nixlore.dev>
References: <47605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47605#issuecomment-426075954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47605&attempt_id=bfc332cb-fcde-4eff-a864-8b3c5f49b907)

Attempted: stern

Partial log (click to expand)
```
github.com/wercker/stern
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/09gjahq5mdpf7azqn1v5z9cqwyb1cv4h-stern-1.8.0-bin
shrinking /nix/store/09gjahq5mdpf7azqn1v5z9cqwyb1cv4h-stern-1.8.0-bin/bin/stern
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/09gjahq5mdpf7azqn1v5z9cqwyb1cv4h-stern-1.8.0-bin/bin
patching script interpreter paths in /nix/store/09gjahq5mdpf7azqn1v5z9cqwyb1cv4h-stern-1.8.0-bin
checking for references to /build in /nix/store/09gjahq5mdpf7azqn1v5z9cqwyb1cv4h-stern-1.8.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
```

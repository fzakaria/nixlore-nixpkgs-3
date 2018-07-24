From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecr-credential-helper: init at 0.1.0
Date: Tue, 24 Jul 2018 14:27:23 +0000
Message-ID: <44050.c407426404@nixpkgs.nixlore.dev>
In-Reply-To: <44050@nixpkgs.nixlore.dev>
References: <44050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44050#issuecomment-407426404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44050&attempt_id=b40a8eb1-9e5e-4570-ba28-3a301738dde7)

Attempted: amazon-ecr-credential-helper

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin
shrinking /nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin/bin/docker-credential-ecr-login
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin/bin
patching script interpreter paths in /nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin
checking for references to /build in /nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/yqgp6hmrj1zbd14vih7z8r5b6jxyqcfk-amazon-ecr-credential-helper-0.1.0-bin
```

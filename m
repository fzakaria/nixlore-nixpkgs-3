From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glbinding: 2.1.4 -> 3.0.2
Date: Sat, 10 Nov 2018 01:22:27 +0000
Message-ID: <50099.c437544516@nixpkgs.nixlore.dev>
In-Reply-To: <50099@nixpkgs.nixlore.dev>
References: <50099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50099#issuecomment-437544516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50099&attempt_id=c21c01d4-e529-415d-ac6f-aeb88948d29c)

Attempted: glbinding

Partial log (click to expand)
```
-- Set runtime path of "/nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2/./glmeta" to "$ORIGIN/lib"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2
shrinking /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2/lib/libglbinding-aux.so.3.0.2
shrinking /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2/lib/libglbinding.so.3.0.2
shrinking /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2/glmeta
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2/lib
patching script interpreter paths in /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2
checking for references to /build in /nix/store/9aayg5qq30hm6q0k70y55n64pdc1cbjc-glbinding-3.0.2...
```

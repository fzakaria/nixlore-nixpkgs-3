From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.103 -> 3.104
Date: Wed, 13 Jun 2018 16:53:25 +0000
Message-ID: <41931.c397009426@nixpkgs.nixlore.dev>
In-Reply-To: <41931@nixpkgs.nixlore.dev>
References: <41931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41931#issuecomment-397009426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41931&attempt_id=fbb0ed68-4ca1-4676-a872-95c60c10a052)

Attempted: xawtv

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/853k029z1v9s89cr27d43ax1xxddm4r9-libXaw-1.0.13-dev/lib
patching script interpreter paths in /nix/store/853k029z1v9s89cr27d43ax1xxddm4r9-libXaw-1.0.13-dev
checking for references to /build in /nix/store/853k029z1v9s89cr27d43ax1xxddm4r9-libXaw-1.0.13-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/axry8hjjm09fbr76xkmxsk7qp7rxwqh4-libXaw-1.0.13-devdoc
gzipping man pages under /nix/store/axry8hjjm09fbr76xkmxsk7qp7rxwqh4-libXaw-1.0.13-devdoc/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/axry8hjjm09fbr76xkmxsk7qp7rxwqh4-libXaw-1.0.13-devdoc
checking for references to /build in /nix/store/axry8hjjm09fbr76xkmxsk7qp7rxwqh4-libXaw-1.0.13-devdoc...
cannot build derivation '/nix/store/kj0g04f7nd82qbg1v4fra8d9yhc0cypx-xawtv-3.104.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kj0g04f7nd82qbg1v4fra8d9yhc0cypx-xawtv-3.104.drv' failed
```

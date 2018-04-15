From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamy: init at 2.1.1
Date: Sun, 15 Apr 2018 20:57:36 +0000
Message-ID: <38897.c381437443@nixpkgs.nixlore.dev>
In-Reply-To: <38897@nixpkgs.nixlore.dev>
References: <38897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38897#issuecomment-381437443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38897&attempt_id=18637c7d-f0b3-499e-a21c-be0858686c39)

Attempted: iamy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4zvcmwf7k9mqma46zvx3130bnjkhpdg7-iamy-2.1.1-bin/bin
patching script interpreter paths in /nix/store/4zvcmwf7k9mqma46zvx3130bnjkhpdg7-iamy-2.1.1-bin
checking for references to /build in /nix/store/4zvcmwf7k9mqma46zvx3130bnjkhpdg7-iamy-2.1.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/gd9g6jf237i4bnsp66rma4xcm2y43jr3-iamy-2.1.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gd9g6jf237i4bnsp66rma4xcm2y43jr3-iamy-2.1.1
/nix/store/gd9g6jf237i4bnsp66rma4xcm2y43jr3-iamy-2.1.1/share/go/src/github.com/99designs/iamy/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/gd9g6jf237i4bnsp66rma4xcm2y43jr3-iamy-2.1.1/share/go/src/github.com/99designs/iamy/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/gd9g6jf237i4bnsp66rma4xcm2y43jr3-iamy-2.1.1...
/nix/store/4zvcmwf7k9mqma46zvx3130bnjkhpdg7-iamy-2.1.1-bin
```

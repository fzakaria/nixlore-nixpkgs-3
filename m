From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Mon, 02 Apr 2018 18:11:39 +0000
Message-ID: <38168.c377998058@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377998058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=7d47192d-77ae-4719-b336-85dfb7b54bbb)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c6bbjfz3lpvinykdda2wc3jrfljqzag-epoxy-1.5.0/lib
patching script interpreter paths in /nix/store/7c6bbjfz3lpvinykdda2wc3jrfljqzag-epoxy-1.5.0
checking for references to /build in /nix/store/7c6bbjfz3lpvinykdda2wc3jrfljqzag-epoxy-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/h2cwizninbg58i0nnmzha7p5dzx6gl5q-epoxy-1.5.0-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2cwizninbg58i0nnmzha7p5dzx6gl5q-epoxy-1.5.0-dev/lib
patching script interpreter paths in /nix/store/h2cwizninbg58i0nnmzha7p5dzx6gl5q-epoxy-1.5.0-dev
checking for references to /build in /nix/store/h2cwizninbg58i0nnmzha7p5dzx6gl5q-epoxy-1.5.0-dev...
/nix/store/7c6bbjfz3lpvinykdda2wc3jrfljqzag-epoxy-1.5.0
```

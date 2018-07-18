From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.22 -> 3.23
Date: Wed, 18 Jul 2018 18:44:34 +0000
Message-ID: <43753.c406034520@nixpkgs.nixlore.dev>
In-Reply-To: <43753@nixpkgs.nixlore.dev>
References: <43753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43753#issuecomment-406034520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43753&attempt_id=42bf8f22-1660-4854-bd4c-16dde7bc08a1)

Attempted: libsvm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23
shrinking /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/bin/svm-predict
shrinking /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/bin/svm-train
shrinking /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/bin/svm-scale
shrinking /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/lib/libsvm.2.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/lib  /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23/bin
patching script interpreter paths in /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23
checking for references to /build in /nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23...
/nix/store/dgvlfcrwd393kjbk16di0fa06an43fin-libsvm-3.23
```

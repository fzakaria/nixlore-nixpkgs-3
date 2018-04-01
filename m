From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 09:13:06 +0000
Message-ID: <38289.c377773675@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377773675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38289&attempt_id=bba63378-2414-430e-8045-ad0a9f01cd5a)

Attempted: lmdb

Partial log (click to expand)
```
gzipping man pages under /nix/store/r6pyfgjlpkpcksrfmsaqs92j93yg3nx3-lmdb-0.9.22-bin/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6pyfgjlpkpcksrfmsaqs92j93yg3nx3-lmdb-0.9.22-bin/bin
patching script interpreter paths in /nix/store/r6pyfgjlpkpcksrfmsaqs92j93yg3nx3-lmdb-0.9.22-bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rb37dxvw45nkffh204wghldbblc9yji6-lmdb-0.9.22/lib
patching script interpreter paths in /nix/store/rb37dxvw45nkffh204wghldbblc9yji6-lmdb-0.9.22
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ngz7chk0pb0fp4l2rd7lsi2q6mbbg86-lmdb-0.9.22-dev/lib
patching script interpreter paths in /nix/store/8ngz7chk0pb0fp4l2rd7lsi2q6mbbg86-lmdb-0.9.22-dev
```

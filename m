From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.8.0 -> 1.9.0
Date: Wed, 11 Apr 2018 07:22:31 +0000
Message-ID: <38731.c380353567@nixpkgs.nixlore.dev>
In-Reply-To: <38731@nixpkgs.nixlore.dev>
References: <38731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38731#issuecomment-380353567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38731&attempt_id=b040f288-0fc2-4612-9632-25b6587530ca)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0
shrinking /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0/bin/flatc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0/lib  /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0/bin
patching script interpreter paths in /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0
checking for references to /tmp/nix-build-flatbuffers-1.9.0.drv-0 in /nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0...
/nix/store/vqpjb5rqq50wg9ib8pdqd1gaqg2bcxhq-flatbuffers-1.9.0
```

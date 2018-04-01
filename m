From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: 2.7.4 -> 3.0.0
Date: Sun, 01 Apr 2018 15:13:21 +0000
Message-ID: <38275.c377793454@nixpkgs.nixlore.dev>
In-Reply-To: <38275@nixpkgs.nixlore.dev>
References: <38275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38275#issuecomment-377793454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38275&attempt_id=e987ff17-eba8-4886-ac18-c5bd8c851240)

Attempted: libamqpcpp

Partial log (click to expand)
```
cp -f src/libamqpcpp.so.3.0.0 /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib
cp -f src/libamqpcpp.a.3.0.0 /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib
ln -r -s -f /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0 /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0
ln -r -s -f /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0 /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.so
ln -r -s -f /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.a.3.0.0 /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib/libamqpcpp.a
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0/lib
patching script interpreter paths in /nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0
/nix/store/lllhwvxc048i8qdj3yp88q1dal3nnzqg-libamqpcpp-3.0.0
```

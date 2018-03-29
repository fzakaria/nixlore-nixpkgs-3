From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.2 -> 7.6.4
Date: Thu, 29 Mar 2018 22:40:05 +0000
Message-ID: <38083.c377394156@nixpkgs.nixlore.dev>
In-Reply-To: <38083@nixpkgs.nixlore.dev>
References: <38083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38083#issuecomment-377394156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38083&attempt_id=d4b13d0d-cbe6-41e8-8469-19b5bc20e44f)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4dirmp2mnijhma4gx2f6bnrigwh6h91l-libatomic_ops-7.6.4-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4dirmp2mnijhma4gx2f6bnrigwh6h91l-libatomic_ops-7.6.4-dev/lib
patching script interpreter paths in /nix/store/4dirmp2mnijhma4gx2f6bnrigwh6h91l-libatomic_ops-7.6.4-dev
checking for references to /build in /nix/store/4dirmp2mnijhma4gx2f6bnrigwh6h91l-libatomic_ops-7.6.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/m85hzi9gcyri571v7yql0wjdqsb0b2z4-libatomic_ops-7.6.4-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m85hzi9gcyri571v7yql0wjdqsb0b2z4-libatomic_ops-7.6.4-doc
checking for references to /build in /nix/store/m85hzi9gcyri571v7yql0wjdqsb0b2z4-libatomic_ops-7.6.4-doc...
/nix/store/n84mhrmyf5gi8ypx3rk8vnj3jzpcr4ss-libatomic_ops-7.6.4
```

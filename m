From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Tue, 20 Mar 2018 16:43:53 +0000
Message-ID: <30429.c374669812@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-374669812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=b543d359-6570-4be7-9c2e-d4f0ccb883b8)

Attempted: alot, gpgme

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7/lib  /nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7/bin
patching script interpreter paths in /nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7
checking for references to /tmp/nix-build-python2.7-alot-0.7.drv-0 in /nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7...
wrapping `/nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7/bin/alot'...
/nix/store/f42bfw7y80gj57lc82bmqid1i2xh6g6j-python2.7-alot-0.7
/nix/store/j3bqsky2k73ixbpf1dgxkrjk75fl7cna-gpgme-1.10.0
```

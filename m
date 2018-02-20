From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joe: 4.4 -> 4.6
Date: Tue, 20 Feb 2018 23:25:53 +0000
Message-ID: <35255.c367157362@nixpkgs.nixlore.dev>
In-Reply-To: <35255@nixpkgs.nixlore.dev>
References: <35255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35255#issuecomment-367157362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35255&attempt_id=e2f2aa4b-d27c-4308-b5cc-c4be5fa48cd9)

Partial log (click to expand)
```
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6/share/doc/joe'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 README.md docs/README.old docs/man.md ChangeLog docs/hacking.md NEWS.md '/nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6/share/doc/joe'
make[2]: Leaving directory '/private/tmp/nix-build-joe-4.6.drv-0/joe-4.6'
make[1]: Leaving directory '/private/tmp/nix-build-joe-4.6.drv-0/joe-4.6'
post-installation fixup
gzipping man pages under /nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6/bin
patching script interpreter paths in /nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6
/nix/store/g4wy9b24v9zk72y7jysrjl0h2bai5q1p-joe-4.6
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Thu, 06 Sep 2018 10:46:43 +0000
Message-ID: <46115.c419049868@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-419049868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46115&attempt_id=df66227a-a4f2-4a6e-88ff-1f253b8d6f6c)

Attempted: stdenv

Partial log (click to expand)
```
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1nfy9i1g7g3z6r7xir1lfbiv93hn2ayf-patch-2.7.6
shrinking /nix/store/1nfy9i1g7g3z6r7xir1lfbiv93hn2ayf-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/1nfy9i1g7g3z6r7xir1lfbiv93hn2ayf-patch-2.7.6/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nfy9i1g7g3z6r7xir1lfbiv93hn2ayf-patch-2.7.6/bin
checking for references to /build in /nix/store/1nfy9i1g7g3z6r7xir1lfbiv93hn2ayf-patch-2.7.6...
building '/nix/store/q6xv2lj678rc16qscpk8bzm8y61l0alq-stdenv-linux.drv'...
/nix/store/0hl7hv7vwjkiiayqxviax7n86k8g6m87-stdenv-linux
```

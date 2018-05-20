From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauche: init at 0.9.5
Date: Sun, 20 May 2018 01:36:29 +0000
Message-ID: <40770.c390451269@nixpkgs.nixlore.dev>
In-Reply-To: <40770@nixpkgs.nixlore.dev>
References: <40770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40770#issuecomment-390451269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40770&attempt_id=c506c5e9-ef82-41cf-8921-b950ffa05980)

Attempted: gauche

Partial log (click to expand)
```
if test -f /usr/local/slib/require.scm && test x86_64-apple-darwin16.3.0 = x86_64-apple-darwin16.3.0 ; then \
  /nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5/bin/gosh -ftest -uslib -E"require 'new-catalog" -Eexit;\
fi
make[1]: Leaving directory '/private/tmp/nix-build-gauche-0.9.5.drv-0/Gauche-0.9.5/lib'
post-installation fixup
gzipping man pages under /nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5/lib  /nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5/bin
patching script interpreter paths in /nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5
/nix/store/pqqpjibm91s1vypzadivpar1pg5mgd5v-gauche-0.9.5
```

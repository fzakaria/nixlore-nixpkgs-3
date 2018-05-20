From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.4 -> 2.9.5
Date: Sun, 20 May 2018 22:12:48 +0000
Message-ID: <40839.c390516816@nixpkgs.nixlore.dev>
In-Reply-To: <40839@nixpkgs.nixlore.dev>
References: <40839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40839#issuecomment-390516816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40839&attempt_id=add4f4bc-110e-4d62-a0cd-4d161df387b2)

Attempted: pari

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.9.5.drv-0/pari-2.9.5'
make[1]: Entering directory '/private/tmp/nix-build-pari-2.9.5.drv-0/pari-2.9.5/doc'
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.9.5.drv-0/pari-2.9.5/doc'
post-installation fixup
gzipping man pages under /nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5/lib  /nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5/bin
patching script interpreter paths in /nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5
/nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/zcn18qg2i9xixzgxk0siv272gqj8bnhl-pari-2.9.5/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```

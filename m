From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 7.0 -> 7.1
Date: Sun, 28 Oct 2018 10:32:49 +0000
Message-ID: <49232.c433693100@nixpkgs.nixlore.dev>
In-Reply-To: <49232@nixpkgs.nixlore.dev>
References: <49232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49232#issuecomment-433693100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49232&attempt_id=fd6893b7-df14-4d63-997f-8041f456323f)

Attempted: racket-minimal

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-racket-minimal-7.1.drv-0/racket-7.1/src/build'
make[1]: Leaving directory '/private/tmp/nix-build-racket-minimal-7.1.drv-0/racket-7.1/src/build'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1/lib  /nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1/bin
patching script interpreter paths in /nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1
/nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mislnlpazva1hg844pzkih1v9fkh735l-racket-minimal-7.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Sat, 21 Jul 2018 18:59:51 +0000
Message-ID: <43561.c406816845@nixpkgs.nixlore.dev>
In-Reply-To: <43561@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#issuecomment-406816845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43561&attempt_id=809727ed-bd74-4923-b009-9f065f98a107)

Attempted: stdenv

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnutar-1.30.drv-0/tar-1.30'
post-installation fixup
gzipping man pages under /nix/store/a9mva9v73fpdf93n2id1ayi32jz7l68x-gnutar-1.30/share/man/
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9mva9v73fpdf93n2id1ayi32jz7l68x-gnutar-1.30/bin
patching script interpreter paths in /nix/store/a9mva9v73fpdf93n2id1ayi32jz7l68x-gnutar-1.30
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/dy6q32qi8zsqkima952f71y5syawn5dr-gnutar-1.30-info
cannot build derivation '/nix/store/vrpijb7qxp3w0iyf8k94yd03nkllv5hr-stdenv-darwin.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vrpijb7qxp3w0iyf8k94yd03nkllv5hr-stdenv-darwin.drv' failed
```

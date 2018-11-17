From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 17:37:19 +0000
Message-ID: <50506.c439633947@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439633947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50506&attempt_id=ba8db1e0-2bf7-4d95-91b3-0f86da7627f0)

Attempted: stress-ng

Partial log (click to expand)
```
cp -rp example-jobs/*.job /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46/share/stress-ng/example-jobs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46
shrinking /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46/bin/stress-ng
gzipping man pages under /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46/bin
patching script interpreter paths in /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46
checking for references to /build in /nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46...
/nix/store/i66gp5yza5hfq0phkbp1shkvi8bqi6v6-stress-ng-0.09.46
```

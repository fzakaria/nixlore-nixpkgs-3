From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Tue, 27 Mar 2018 17:00:33 +0000
Message-ID: <37717.c376599380@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-376599380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=9545699f-9d35-4948-9ef1-f559fb174ce0)

Attempted: qpid-cpp

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/lib64  /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/libexec  /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/bin  /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/sbin
patching script interpreter paths in /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0
/nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd-primary: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0...
moving /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/sbin/* to /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/bin
moving /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/lib64/* to /nix/store/iwzhr6w4ab5ppyww6nzwaq9x4kdrmf5p-qpid-cpp-1.37.0/lib
building '/nix/store/ang05hdplgp0qhmkqacbllkb84mdyh7k-qpid-cpp-1.37.0-env.drv'...
created 56 symlinks in user environment
```

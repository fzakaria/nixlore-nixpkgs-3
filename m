From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Mon, 19 Nov 2018 20:29:47 +0000
Message-ID: <48803.c440031280@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-440031280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=a0267f1b-bc35-4983-9a7f-0e5e1b0bb3e3)

Attempted: c-ares, ncurses, openssl, perl, proot, zlib

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0b5bvyqz6hy754c5cm2imsln59kjprvd-proot-5.1.0.20171015/bin
patching script interpreter paths in /nix/store/0b5bvyqz6hy754c5cm2imsln59kjprvd-proot-5.1.0.20171015
checking for references to /build in /nix/store/0b5bvyqz6hy754c5cm2imsln59kjprvd-proot-5.1.0.20171015...
/nix/store/rshs7r6pm9d78mxfvx7b44pahq9zkcls-c-ares-1.14.0
/nix/store/iirmif7qgp7pgbv80z5x1sj3hbay893d-ncurses-6.1
/nix/store/qvsgzbf8h2b5fxrg80mzlvj59i28xlny-openssl-1.0.2p-bin
/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0
/nix/store/0b5bvyqz6hy754c5cm2imsln59kjprvd-proot-5.1.0.20171015
/nix/store/di0d17idlw6fxf3qwpfyxciw94ywi664-zlib-1.2.11
```

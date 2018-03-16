From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Fri, 16 Mar 2018 09:10:31 +0000
Message-ID: <37162.c373649349@nixpkgs.nixlore.dev>
In-Reply-To: <37162@nixpkgs.nixlore.dev>
References: <37162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37162#issuecomment-373649349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37162&attempt_id=faaf2178-ce0e-4839-8f8a-5bb755ced95a)

Attempted: atlas

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fstack-protector-strong' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/ly6hy8z6xf2pwk0flmg2aj1a7xi8r62b-gfortran-7.3.0/lib/gcc/x86_64-apple-darwin/7.3.0/include-fixed' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/izqsq6zdnpwg8si5xphdkmwd4hqbrgc5-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/raznlwdmbmr5irilys5y7fgansvm17ab-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/izqsq6zdnpwg8si5xphdkmwd4hqbrgc5-libc++-5.0.1/include' [-Wunused-command-line-argument]
building of '/nix/store/1jnhpk1m1gwcf9db348b6fp3acxw5naa-atlas-3.10.3.drv' timed out after 1800 seconds
error: build of '/nix/store/1jnhpk1m1gwcf9db348b6fp3acxw5naa-atlas-3.10.3.drv' failed
```

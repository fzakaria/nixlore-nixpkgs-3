From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.5 -> 0.11.6
Date: Sat, 27 Oct 2018 17:24:55 +0000
Message-ID: <49288.c433639351@nixpkgs.nixlore.dev>
In-Reply-To: <49288@nixpkgs.nixlore.dev>
References: <49288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49288#issuecomment-433639351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49288&attempt_id=c6ac7a04-238c-44ac-9975-49ee86ea7f7f)

Attempted: rdkafka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6
shrinking /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6/lib/librdkafka++.so.1
shrinking /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6/lib/librdkafka.so.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6/lib
patching script interpreter paths in /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6
checking for references to /build in /nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6...
/nix/store/q8dfj93blac9pwkkbjsl1iv751hy3qsw-rdkafka-0.11.6
```

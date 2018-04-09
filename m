From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: enable musl-gcc, ld.musl-clang, musl-clang
Date: Mon, 09 Apr 2018 15:37:01 +0000
Message-ID: <38651.c379795433@nixpkgs.nixlore.dev>
In-Reply-To: <38651@nixpkgs.nixlore.dev>
References: <38651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38651#issuecomment-379795433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38651&attempt_id=d2dc542c-4512-4d35-bf6b-7ef15b879bdf)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev
patching script interpreter paths in /nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev
/nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/76na9nnjj52wn9dkpmsr8w0s3mjb4wma-musl-1.1.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/kq5r4g4fgshy3ird3k0gsf1pmngyy460-musl-1.1.19-debug
patching script interpreter paths in /nix/store/kq5r4g4fgshy3ird3k0gsf1pmngyy460-musl-1.1.19-debug
checking for references to /build in /nix/store/kq5r4g4fgshy3ird3k0gsf1pmngyy460-musl-1.1.19-debug...
/nix/store/hbdbq889c7wixj0rzwp47j506hkrwk2w-musl-1.1.19
```

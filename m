From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:29:02 +0000
Message-ID: <49235.c433612606@nixpkgs.nixlore.dev>
In-Reply-To: <49235@nixpkgs.nixlore.dev>
References: <49235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49235#issuecomment-433612606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49235&attempt_id=e631d925-a982-4802-af30-9ba8f0af29ff)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/ld7sg9d1iqkilslhglfdj80ni8p0hjn5-alsa-lib-1.1.7/bin/aserver
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ld7sg9d1iqkilslhglfdj80ni8p0hjn5-alsa-lib-1.1.7/lib  /nix/store/ld7sg9d1iqkilslhglfdj80ni8p0hjn5-alsa-lib-1.1.7/bin
patching script interpreter paths in /nix/store/ld7sg9d1iqkilslhglfdj80ni8p0hjn5-alsa-lib-1.1.7
checking for references to /build in /nix/store/ld7sg9d1iqkilslhglfdj80ni8p0hjn5-alsa-lib-1.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/hbpk6dv2cxx9xh80x6cdv8f9hg8viwhh-alsa-lib-1.1.7-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbpk6dv2cxx9xh80x6cdv8f9hg8viwhh-alsa-lib-1.1.7-dev/lib
patching script interpreter paths in /nix/store/hbpk6dv2cxx9xh80x6cdv8f9hg8viwhh-alsa-lib-1.1.7-dev
checking for references to /build in /nix/store/hbpk6dv2cxx9xh80x6cdv8f9hg8viwhh-alsa-lib-1.1.7-dev...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Thu, 18 Oct 2018 19:36:07 +0000
Message-ID: <48550.c431134952@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-431134952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=22859bfe-2ae1-4f7f-9d2c-5f9c3b35c6c5)

Attempted: systemd, apparmor-parser

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b3138s7y161sz3yg2ki6fgarp9j2zqmq-systemd-239-man
checking for references to /build in /nix/store/b3138s7y161sz3yg2ki6fgarp9j2zqmq-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/rjl0dsqv2fba99vqkw7m1bg477sfmm85-systemd-239-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjl0dsqv2fba99vqkw7m1bg477sfmm85-systemd-239-dev/lib
patching script interpreter paths in /nix/store/rjl0dsqv2fba99vqkw7m1bg477sfmm85-systemd-239-dev
checking for references to /build in /nix/store/rjl0dsqv2fba99vqkw7m1bg477sfmm85-systemd-239-dev...
/nix/store/5zfibniqhs22c57svmb4kfh4jj9wals1-systemd-239
/nix/store/qpx4922inj6hwrvszza3jm00c8jfqnby-apparmor-parser-2.13.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: Add preload wrapper for stat()
Date: Mon, 12 Nov 2018 12:29:30 +0000
Message-ID: <50267.c437861615@nixpkgs.nixlore.dev>
In-Reply-To: <50267@nixpkgs.nixlore.dev>
References: <50267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50267#issuecomment-437861615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50267&attempt_id=d5c17e33-958b-49d6-9c9c-607d81901f4e)

Attempted: libredirect

Partial log (click to expand)
```
'libredirect.so' -> '/nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0/lib/libredirect.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0
shrinking /nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0/lib/libredirect.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0/lib
patching script interpreter paths in /nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0
checking for references to /build in /nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0...
running install tests
/nix/store/4bymfdk8a65xcdca17lfm9hxic03ibn1-libredirect-0
```

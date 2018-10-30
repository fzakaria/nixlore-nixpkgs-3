From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.0 -> 3.2.1, enable tests, now uses libidn2
Date: Tue, 30 Oct 2018 15:52:15 +0000
Message-ID: <49390.c434357287@nixpkgs.nixlore.dev>
In-Reply-To: <49390@nixpkgs.nixlore.dev>
References: <49390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49390#issuecomment-434357287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49390&attempt_id=9284b1df-207e-4f37-8e2b-0b8adc409465)

Attempted: notmuch, astroid

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28
shrinking /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28/bin/notmuch
shrinking /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28/lib/libnotmuch.so.5.2.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28/lib  /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28/bin
patching script interpreter paths in /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28
checking for references to /build in /nix/store/vsjgjcrrfc6804ji1nwd78v0v0zffkiz-notmuch-0.28...
cannot build derivation '/nix/store/r5x51b4qlsmcch3rvkqqg3qrjp1w8wf2-astroid-0.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r5x51b4qlsmcch3rvkqqg3qrjp1w8wf2-astroid-0.14.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshield: 1.4.2 -> 1.4.3
Date: Thu, 08 Nov 2018 20:53:01 +0000
Message-ID: <49941.c437151636@nixpkgs.nixlore.dev>
In-Reply-To: <49941@nixpkgs.nixlore.dev>
References: <49941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49941#issuecomment-437151636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49941&attempt_id=18cfc86f-c82a-4cb6-89bc-0531fda27f6f)

Attempted: unshield

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3
shrinking /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3/lib/libunshield.so.0.0.0
shrinking /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3/bin/unshield
gzipping man pages under /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3/lib  /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3/bin
patching script interpreter paths in /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3
checking for references to /build in /nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3...
/nix/store/zzkp7jm9jbhy5c865z6dgbawlza93svm-unshield-1.4.3
```

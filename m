From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.43.1 -> 1.44
Date: Tue, 16 Oct 2018 07:42:19 +0000
Message-ID: <48537.c430134539@nixpkgs.nixlore.dev>
In-Reply-To: <48537@nixpkgs.nixlore.dev>
References: <48537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48537#issuecomment-430134539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48537&attempt_id=eabf4a80-3f00-43e0-9348-d14a3721fc15)

Attempted: rclone

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/riyib208qg7wbw913ks5siyzv3gagdvx-rclone-1.44-bin/bin
patching script interpreter paths in /nix/store/riyib208qg7wbw913ks5siyzv3gagdvx-rclone-1.44-bin
checking for references to /build in /nix/store/riyib208qg7wbw913ks5siyzv3gagdvx-rclone-1.44-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/i3lh1s3clxqvgc5y155qjsv1rdbjdq68-rclone-1.44-man
gzipping man pages under /nix/store/i3lh1s3clxqvgc5y155qjsv1rdbjdq68-rclone-1.44-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i3lh1s3clxqvgc5y155qjsv1rdbjdq68-rclone-1.44-man
checking for references to /build in /nix/store/i3lh1s3clxqvgc5y155qjsv1rdbjdq68-rclone-1.44-man...
/nix/store/riyib208qg7wbw913ks5siyzv3gagdvx-rclone-1.44-bin
```

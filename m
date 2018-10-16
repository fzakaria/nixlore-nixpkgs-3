From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.43.1 -> 1.44
Date: Tue, 16 Oct 2018 07:36:25 +0000
Message-ID: <48537.c430132954@nixpkgs.nixlore.dev>
In-Reply-To: <48537@nixpkgs.nixlore.dev>
References: <48537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48537#issuecomment-430132954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48537&attempt_id=4629fd2c-bbfe-4d0a-b93b-b0a1f6564c03)

Attempted: rclone

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l78acq93qjhdzv8k08x521k6m5i267a-rclone-1.44-bin/bin
patching script interpreter paths in /nix/store/2l78acq93qjhdzv8k08x521k6m5i267a-rclone-1.44-bin
checking for references to /build in /nix/store/2l78acq93qjhdzv8k08x521k6m5i267a-rclone-1.44-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/i3431pp256alcn42mq3mk4aq9xsr6djw-rclone-1.44-man
gzipping man pages under /nix/store/i3431pp256alcn42mq3mk4aq9xsr6djw-rclone-1.44-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i3431pp256alcn42mq3mk4aq9xsr6djw-rclone-1.44-man
checking for references to /build in /nix/store/i3431pp256alcn42mq3mk4aq9xsr6djw-rclone-1.44-man...
```

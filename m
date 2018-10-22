From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Mon, 22 Oct 2018 20:30:22 +0000
Message-ID: <48414.c431972790@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-431972790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=ff1eff56-3158-4e74-9e6b-88414fd1a227)

Attempted: libowfat, gatling, opentracker

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26
shrinking /nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26/bin/opentracker
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26/bin
patching script interpreter paths in /nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26
checking for references to /build in /nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26...
/nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32
/nix/store/0i8qbpbgwd0v5msa71aldyip18sdcvjz-gatling-0.15
/nix/store/nxw9n0i3m54hw649445kivhk25h6d62k-opentracker-2018-05-26
```

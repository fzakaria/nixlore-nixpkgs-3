From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.12 -> 8.13
Date: Tue, 16 Oct 2018 06:35:45 +0000
Message-ID: <48524.c430118103@nixpkgs.nixlore.dev>
In-Reply-To: <48524@nixpkgs.nixlore.dev>
References: <48524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48524#issuecomment-430118103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48524&attempt_id=30985b64-6aa4-4a22-afc9-867973a5a0cd)

Attempted: checkstyle

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xz2xfnc0g894v6as9l45qqrld17n3j6a-checkstyle-8.13
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xz2xfnc0g894v6as9l45qqrld17n3j6a-checkstyle-8.13/bin
patching script interpreter paths in /nix/store/xz2xfnc0g894v6as9l45qqrld17n3j6a-checkstyle-8.13
checking for references to /build in /nix/store/xz2xfnc0g894v6as9l45qqrld17n3j6a-checkstyle-8.13...
/nix/store/xz2xfnc0g894v6as9l45qqrld17n3j6a-checkstyle-8.13
```

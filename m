From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.49.2 -> 0.50
Date: Wed, 31 Oct 2018 14:18:47 +0000
Message-ID: <49525.c434704561@nixpkgs.nixlore.dev>
In-Reply-To: <49525@nixpkgs.nixlore.dev>
References: <49525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49525#issuecomment-434704561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49525&attempt_id=9ea90acc-bc57-4f9c-ad7c-09f831a922f0)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin
shrinking /nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin/bin/hugo
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin/bin
patching script interpreter paths in /nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin
checking for references to /build in /nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/2d21fijj0k6q1ywdjfgpwqb0wnz0mfmi-hugo-0.50-bin
```

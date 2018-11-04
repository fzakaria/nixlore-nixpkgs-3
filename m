From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 1.9.11 -> 2.1
Date: Sun, 04 Nov 2018 23:37:45 +0000
Message-ID: <49767.c435719474@nixpkgs.nixlore.dev>
In-Reply-To: <49767@nixpkgs.nixlore.dev>
References: <49767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49767#issuecomment-435719474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49767&attempt_id=ab7d4d8f-8119-491c-854a-00e720ecf8fa)

Attempted: svtplay-dl

Partial log (click to expand)
```
mv -f lib/svtplay-dl .
install -d /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1/bin
install -m 755 svtplay-dl /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1/bin
patching script interpreter paths in /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1
checking for references to /build in /nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1...
/nix/store/0v4mgasb8yqalpn3vkyiwbavsbw3zq8a-svtplay-dl-2.1
```

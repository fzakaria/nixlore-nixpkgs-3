From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: 4.2.8p11 -> 4.2.8p12
Date: Fri, 17 Aug 2018 04:20:42 +0000
Message-ID: <45180.c413753365@nixpkgs.nixlore.dev>
In-Reply-To: <45180@nixpkgs.nixlore.dev>
References: <45180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45180#issuecomment-413753365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45180&attempt_id=7b97b826-b3c9-4ad6-ba63-f4083cf49f16)

Attempted: ntp

Partial log (click to expand)
```
shrinking /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/bin/ntpdate
shrinking /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/bin/ntpd
shrinking /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/bin/sntp
gzipping man pages under /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/libexec  /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/bin  /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/sbin
patching script interpreter paths in /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12
checking for references to /build in /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12...
moving /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/sbin/* to /nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12/bin
/nix/store/r1yhq75cx6yc3p1l378sqkv7gmk7hc06-ntp-4.2.8p12
```

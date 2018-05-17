From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: 4.2.8p10 -> 4.2.8p11
Date: Thu, 17 May 2018 12:02:27 +0000
Message-ID: <40661.c389842641@nixpkgs.nixlore.dev>
In-Reply-To: <40661@nixpkgs.nixlore.dev>
References: <40661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40661#issuecomment-389842641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40661&attempt_id=8738a9f9-d58b-4ead-b173-0f4699e4f6a3)

Attempted: ntp

Partial log (click to expand)
```
shrinking /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/bin/ntpdate
shrinking /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/bin/ntpd
shrinking /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/bin/sntp
gzipping man pages under /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/libexec  /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/bin  /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/sbin
patching script interpreter paths in /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11
checking for references to /build in /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11...
moving /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/sbin/* to /nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11/bin
/nix/store/d2bf34fd49ggym2fy0d767hvkhlmr8vz-ntp-4.2.8p11
```

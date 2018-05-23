From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.44 -> 5.45
Date: Wed, 23 May 2018 02:01:56 +0000
Message-ID: <40950.c391196341@nixpkgs.nixlore.dev>
In-Reply-To: <40950@nixpkgs.nixlore.dev>
References: <40950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40950#issuecomment-391196341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40950&attempt_id=68b7fd1b-a7d3-4d31-b142-030fb84482a5)

Attempted: stunnel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45
shrinking /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45/lib/stunnel/libstunnel.so
shrinking /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45/bin/stunnel
gzipping man pages under /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45/lib  /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45/bin
patching script interpreter paths in /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45
checking for references to /build in /nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45...
/nix/store/gzd7n41q5v84zbngxm5qxdsimdbb679x-stunnel-5.45
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "psmisc: 23.1 -> 23.2 (#45169)"
Date: Sat, 01 Sep 2018 21:10:09 +0000
Message-ID: <45918.c417887174@nixpkgs.nixlore.dev>
In-Reply-To: <45918@nixpkgs.nixlore.dev>
References: <45918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45918#issuecomment-417887174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45918&attempt_id=4b18029a-b361-4573-a73e-726e57a0ae71)

Attempted: psmisc

Partial log (click to expand)
```
shrinking /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/bin/pstree
shrinking /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/bin/prtstat
shrinking /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/bin/pslog
shrinking /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/bin/killall
gzipping man pages under /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1/bin
patching script interpreter paths in /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1
checking for references to /build in /nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1...
/nix/store/rsb4gp8d4x5lsf8p7vsa3r9lpaiklp4r-psmisc-23.1
```

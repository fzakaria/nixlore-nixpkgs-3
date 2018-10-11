From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 05:16:55 +0000
Message-ID: <48108.c428823685@nixpkgs.nixlore.dev>
In-Reply-To: <48108@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#issuecomment-428823685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48108&attempt_id=cd9b14f7-0ae0-4031-8d72-3bbb66b9af5b)

Attempted: teleconsole

Partial log (click to expand)
```
# github.com/gravitational/teleport/vendor/github.com/kr/pty
go/src/github.com/gravitational/teleport/vendor/github.com/kr/pty/pty_linux.go:34:8: undefined: _C_uint
go/src/github.com/gravitational/teleport/vendor/github.com/kr/pty/pty_linux.go:43:8: undefined: _C_int
# github.com/gravitational/teleport/vendor/github.com/boltdb/bolt
go/src/github.com/gravitational/teleport/vendor/github.com/boltdb/bolt/db.go:85:13: undefined: maxMapSize
# github.com/gravitational/teleport/vendor/github.com/kr/pty
go/src/github.com/gravitational/teleport/vendor/github.com/kr/pty/pty_linux.go:34:8: undefined: _C_uint
go/src/github.com/gravitational/teleport/vendor/github.com/kr/pty/pty_linux.go:43:8: undefined: _C_int
builder for '/nix/store/akq4gyfv3v83pm8rd1sb6za7malsgafm-teleconsole-0.4.0.drv' failed with exit code 5
error: build of '/nix/store/akq4gyfv3v83pm8rd1sb6za7malsgafm-teleconsole-0.4.0.drv' failed
```

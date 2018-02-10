From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pcstat: init at (shortRev 91a7346)
Date: Sat, 10 Feb 2018 21:25:53 +0000
Message-ID: <33643.c364694198@nixpkgs.nixlore.dev>
In-Reply-To: <33643@nixpkgs.nixlore.dev>
References: <33643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33643#issuecomment-364694198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33643&attempt_id=c2791bb2-6771-4fc9-a2ee-1cd5d86e1e5d)

Partial log (click to expand)
```
golang.org/x/sys/unix
github.com/tobert/pcstat
# github.com/tobert/pcstat
go/src/github.com/tobert/pcstat/mnt_ns_linux.go:66:30: undefined: SYS_SETNS
golang.org/x/sys/unix
github.com/tobert/pcstat
# github.com/tobert/pcstat
go/src/github.com/tobert/pcstat/mnt_ns_linux.go:66:30: undefined: SYS_SETNS
builder for '/nix/store/2i4n0jgkfk7is2inj2hvlz17fcp2ddkr-pcstat-91a7346.drv' failed with exit code 2
error: build of '/nix/store/2i4n0jgkfk7is2inj2hvlz17fcp2ddkr-pcstat-91a7346.drv' failed
```

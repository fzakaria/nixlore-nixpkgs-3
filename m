From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pcstat: init at (shortRev 91a7346)
Date: Mon, 12 Mar 2018 13:41:58 +0000
Message-ID: <33643.c372313155@nixpkgs.nixlore.dev>
In-Reply-To: <33643@nixpkgs.nixlore.dev>
References: <33643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33643#issuecomment-372313155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33643&attempt_id=7a240d38-1265-4819-b728-a3a43ed1e3d5)

Attempted: pcstat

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
builder for '/nix/store/zkl2is2di0v0yllsb7zflif5cacr2010-pcstat-2017-05-28.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/zkl2is2di0v0yllsb7zflif5cacr2010-pcstat-2017-05-28.drv' failed
```

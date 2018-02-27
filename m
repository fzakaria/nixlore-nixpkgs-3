From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdmacm: 1.0.21 -> 1.1.0
Date: Tue, 27 Feb 2018 05:59:32 +0000
Message-ID: <35797.c368757026@nixpkgs.nixlore.dev>
In-Reply-To: <35797@nixpkgs.nixlore.dev>
References: <35797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35797#issuecomment-368757026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35797&attempt_id=6d0d1363-8ac7-48ae-bb39-6a72240eef45)

Partial log (click to expand)
```
/usr/convex/getsysinfo =

UNAME_MACHINE = aarch64
UNAME_RELEASE = 4.15.3
UNAME_SYSTEM  = Linux
UNAME_VERSION = #1-NixOS SMP PREEMPT Mon Feb 12 06:07:23 UTC 2018
configure: error: cannot guess build type; you must specify one
builder for '/nix/store/05pjrb6qn4ascd0yaih8bhfhb8b79xag-libibverbs-1.1.8.drv' failed with exit code 1
cannot build derivation '/nix/store/w7ih22qpaxr6nn9lq3jdcw0cymlcsn5q-librdmacm-1.1.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w7ih22qpaxr6nn9lq3jdcw0cymlcsn5q-librdmacm-1.1.0.drv' failed
```

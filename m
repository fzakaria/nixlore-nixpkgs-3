From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: init at 1.3.0
Date: Tue, 10 Apr 2018 07:47:24 +0000
Message-ID: <38658.c380006967@nixpkgs.nixlore.dev>
In-Reply-To: <38658@nixpkgs.nixlore.dev>
References: <38658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38658#issuecomment-380006967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38658&attempt_id=6d4e6321-5a0c-4f60-a7d4-00570c84b095)

Attempted: dnsdist

Partial log (click to expand)
```
make[4]: Leaving directory '/build/dnsdist-1.3.0'
make[3]: *** [Makefile:1439: check-TESTS] Error 2
make[3]: Leaving directory '/build/dnsdist-1.3.0'
make[2]: *** [Makefile:1667: check-am] Error 2
make[2]: Leaving directory '/build/dnsdist-1.3.0'
make[1]: *** [Makefile:1216: check-recursive] Error 1
make[1]: Leaving directory '/build/dnsdist-1.3.0'
make: *** [Makefile:1669: check] Error 2
builder for '/nix/store/cn21xw0yy1al86np7dz1yyq6k0a5z9ss-dnsdist-1.3.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/cn21xw0yy1al86np7dz1yyq6k0a5z9ss-dnsdist-1.3.0.drv' failed
```

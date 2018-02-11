From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Sun, 11 Feb 2018 17:46:35 +0000
Message-ID: <34706.c364771359@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#issuecomment-364771359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34706&attempt_id=c8e4e8ac-11ff-47f9-a817-ab1ac0de8f34)

Partial log (click to expand)
```
fi # Make sure the highscore file has non-zero length to make rpmlint happy...
mkdir: cannot create directory '/var': Permission denied
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: line 2: /var/xjump/highscores: No such file or directory
make[2]: *** [Makefile:1010: install-exec-hook] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:936: install-exec-am] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:881: install-am] Error 2
builder for '/nix/store/kn2qqi2ysqj0vj8sk2hacw51lvj04hz5-xjump-2.9.3.drv' failed with exit code 2
error: build of '/nix/store/kn2qqi2ysqj0vj8sk2hacw51lvj04hz5-xjump-2.9.3.drv' failed
```

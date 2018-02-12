From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Mon, 12 Feb 2018 08:21:57 +0000
Message-ID: <34706.c364853679@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#issuecomment-364853679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34706&attempt_id=5fc2e35d-2936-4505-9e8f-7fe5cd69a510)

Partial log (click to expand)
```
fi # Make sure the highscore file has non-zero length to make rpmlint happy...
mkdir: cannot create directory '/var': Permission denied
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: line 2: /var/xjump/highscores: No such file or directory
make[2]: *** [Makefile:1010: install-exec-hook] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:936: install-exec-am] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:881: install-am] Error 2
builder for '/nix/store/h55j8jh7riqcsiaadp9kadfkayb23iy2-xjump-2.9.3.drv' failed with exit code 2
error: build of '/nix/store/h55j8jh7riqcsiaadp9kadfkayb23iy2-xjump-2.9.3.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.18 -> 0.7.18.1
Date: Fri, 07 Sep 2018 06:37:35 +0000
Message-ID: <46289.c419338404@nixpkgs.nixlore.dev>
In-Reply-To: <46289@nixpkgs.nixlore.dev>
References: <46289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46289#issuecomment-419338404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46289&attempt_id=0bcb31ed-f16c-46f8-b6ed-02fe48d25b2c)

Attempted: duplicity

Partial log (click to expand)
```
shrinking /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/lib  /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/bin
patching script interpreter paths in /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1
checking for references to /build in /nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1...
wrapping `/nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/bin/.rdiffdir-wrapped'...
wrapping `/nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1/bin/..duplicity-wrapped-wrapped'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/1m26y5z9bswrysmxgmr83j3pvggh9g4n-duplicity-0.7.18.1
```

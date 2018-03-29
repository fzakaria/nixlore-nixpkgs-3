From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radamsa: 0.4 -> 0.5
Date: Thu, 29 Mar 2018 17:43:09 +0000
Message-ID: <38056.c377315761@nixpkgs.nixlore.dev>
In-Reply-To: <38056@nixpkgs.nixlore.dev>
References: <38056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38056#issuecomment-377315761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38056&attempt_id=8dab29f1-bc94-4346-96a3-b277785fb77e)

Attempted: radamsa

Partial log (click to expand)
```
cat doc/radamsa.1 | gzip -9 > /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5/share/man/man1/radamsa.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5
shrinking /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5/bin/radamsa
gzipping man pages under /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5/bin
patching script interpreter paths in /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5
checking for references to /build in /nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5...
/nix/store/vjls4rpfr18a844phj56y6zkgjhkk44n-radamsa-0.5
```

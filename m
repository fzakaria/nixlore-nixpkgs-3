From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radamsa: 0.4 -> 0.5
Date: Thu, 29 Mar 2018 17:56:23 +0000
Message-ID: <38056.c377319642@nixpkgs.nixlore.dev>
In-Reply-To: <38056@nixpkgs.nixlore.dev>
References: <38056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38056#issuecomment-377319642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38056&attempt_id=6ece2c1a-d618-4666-a099-5f7a327e3022)

Attempted: radamsa

Partial log (click to expand)
```
cat doc/radamsa.1 | gzip -9 > /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5/share/man/man1/radamsa.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5
shrinking /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5/bin/radamsa
gzipping man pages under /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5/bin
patching script interpreter paths in /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5
checking for references to /build in /nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5...
/nix/store/062i4h55kiw2ar9128yx6klxhdff76j6-radamsa-0.5
```

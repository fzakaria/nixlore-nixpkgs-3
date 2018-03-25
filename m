From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opal: build with gcc6
Date: Sun, 25 Mar 2018 17:24:07 +0000
Message-ID: <37776.c375987478@nixpkgs.nixlore.dev>
In-Reply-To: <37776@nixpkgs.nixlore.dev>
References: <37776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37776#issuecomment-375987478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37776&attempt_id=30fe20e5-2129-4d32-a475-15d1d9d02942)

Attempted: opal

Partial log (click to expand)
```
shrinking /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/lpc10_ptplugin.so
shrinking /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/silk_ptplugin.so
shrinking /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/g7222_ptplugin.so
shrinking /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/g726_ptplugin.so
shrinking /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib/libopal.so.3.10.10
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10/lib
patching script interpreter paths in /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10
checking for references to /tmp/nix-build-opal-3.10.10.drv-0 in /nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10...
/nix/store/3gazili71lfflsvkwfc3yv7wk9c2inhy-opal-3.10.10
```

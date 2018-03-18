From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [17.09] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 22:25:27 +0000
Message-ID: <37313.c374057969@nixpkgs.nixlore.dev>
In-Reply-To: <37313@nixpkgs.nixlore.dev>
References: <37313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37313#issuecomment-374057969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37313&attempt_id=6460c321-9d59-4244-abbd-b19c86111e39)

Attempted: nspr

Partial log (click to expand)
```
/nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18/lib/libplds4.dylib: fixing dylib
/nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18/lib/libnspr4.dylib: fixing dylib
/nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18/lib/libplc4.dylib: fixing dylib
/nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18/lib/libplds4.dylib: fixing dylib
stripping (with flags -S) in /nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18/lib
patching script interpreter paths in /nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18
stripping (with flags -S) in /nix/store/18i9zcgfa3c0q3i04jp7ncsicdp9r2pr-nspr-4.18-dev/lib  /nix/store/18i9zcgfa3c0q3i04jp7ncsicdp9r2pr-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/18i9zcgfa3c0q3i04jp7ncsicdp9r2pr-nspr-4.18-dev
/nix/store/18i9zcgfa3c0q3i04jp7ncsicdp9r2pr-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/sh"
/nix/store/6lzlinvlkgvpxgyrhn29sbgi0c23m53k-nspr-4.18
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 52.8.1esr-7.5-1 -> 52.9.0esr-7.5-2
Date: Mon, 02 Jul 2018 03:30:11 +0000
Message-ID: <42856.c401662268@nixpkgs.nixlore.dev>
In-Reply-To: <42856@nixpkgs.nixlore.dev>
References: <42856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42856#issuecomment-401662268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42856&attempt_id=01e21d85-5375-47e5-91a5-e0eec52414a5)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/libssl3.so
shrinking /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/libsoftokn3.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6/lib  /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6/bin
patching script interpreter paths in /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6
/nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6...
running install tests
Mozilla Firefox 52.9.0
/nix/store/hsh64bvyv319dcxlsv2k9kr1jbjp1s6h-tor-browser-unwrapped-7.5.6
```

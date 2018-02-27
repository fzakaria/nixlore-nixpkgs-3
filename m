From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.9.10 -> 0.9.12
Date: Tue, 27 Feb 2018 06:02:13 +0000
Message-ID: <35793.c368757503@nixpkgs.nixlore.dev>
In-Reply-To: <35793@nixpkgs.nixlore.dev>
References: <35793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35793#issuecomment-368757503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35793&attempt_id=b4cc2583-2805-4794-8e14-e5b737449d9b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12
shrinking /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/bin/ofx2qif
shrinking /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/bin/ofxdump
shrinking /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/lib/libofx.so.7.0.1
gzipping man pages under /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/lib  /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12/bin 
patching script interpreter paths in /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12
checking for references to /tmp/nix-build-libofx-0.9.12.drv-0 in /nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12...
/nix/store/i715fag3lnprgjw9nj4j1xkjc3vijwp1-libofx-0.9.12
```

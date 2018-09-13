From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: 1.0.4 -> 1.0.5
Date: Thu, 13 Sep 2018 22:53:05 +0000
Message-ID: <46633.c421177466@nixpkgs.nixlore.dev>
In-Reply-To: <46633@nixpkgs.nixlore.dev>
References: <46633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46633#issuecomment-421177466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46633&attempt_id=fca8cd0d-4b09-4f5a-ac8c-177c20a3ba7e)

Attempted: pdftag

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5/bin/pdftag
shrinking RPATHs of ELF executables and libraries in /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5
shrinking /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5/bin/.pdftag-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5/bin
patching script interpreter paths in /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5
checking for references to /build in /nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5...
/nix/store/h0w8k4azjbk1hfy5s40c7pa40ia58dp5-pdftag-1.0.5
```

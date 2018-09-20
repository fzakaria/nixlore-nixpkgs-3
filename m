From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgraphviewer: 2.4.2 -> 2.4.3
Date: Thu, 20 Sep 2018 18:57:50 +0000
Message-ID: <47031.c423295357@nixpkgs.nixlore.dev>
In-Reply-To: <47031@nixpkgs.nixlore.dev>
References: <47031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47031#issuecomment-423295357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47031&attempt_id=bcca5e7a-0277-4e99-8384-d2005d8015d7)

Attempted: kgraphviewer

Partial log (click to expand)
```
shrinking /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3/lib/qt-5.11/plugins/kgraphviewerpart.so
shrinking /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3/lib/libkgraphviewer.so.2.4.3
shrinking /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3/bin/.kgraphviewer-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3/lib  /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3/bin
patching script interpreter paths in /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3
checking for references to /build in /nix/store/wddz61dczxm3pmlajakj87vcsq8wrbqf-kgraphviewer-2.4.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```

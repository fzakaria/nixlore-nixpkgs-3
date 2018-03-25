From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: 2.0.0 -> 2.1.0
Date: Sun, 25 Mar 2018 21:21:09 +0000
Message-ID: <37796.c376004525@nixpkgs.nixlore.dev>
In-Reply-To: <37796@nixpkgs.nixlore.dev>
References: <37796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37796#issuecomment-376004525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37796&attempt_id=b8c7a8ae-5927-492b-88fa-41b863093de6)

Attempted: glew

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x4i09kihcgw7plqhnwgv96kprz5x32jx-glew-2.1.0-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4i09kihcgw7plqhnwgv96kprz5x32jx-glew-2.1.0-dev/lib
patching script interpreter paths in /nix/store/x4i09kihcgw7plqhnwgv96kprz5x32jx-glew-2.1.0-dev
checking for references to /build in /nix/store/x4i09kihcgw7plqhnwgv96kprz5x32jx-glew-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l9yhazh2zb7g1646mw33wdm3y5cmz7j9-glew-2.1.0-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/l9yhazh2zb7g1646mw33wdm3y5cmz7j9-glew-2.1.0-doc
checking for references to /build in /nix/store/l9yhazh2zb7g1646mw33wdm3y5cmz7j9-glew-2.1.0-doc...
/nix/store/r6kh84dxq1pi99hcc2dip060kwbg5164-glew-2.1.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luatex: patch to fix crash w/gcc7
Date: Tue, 27 Feb 2018 19:01:32 +0000
Message-ID: <35887.c368988561@nixpkgs.nixlore.dev>
In-Reply-To: <35887@nixpkgs.nixlore.dev>
References: <35887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35887#issuecomment-368988561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35887&attempt_id=6cb572fd-5f4b-4d32-a5b5-f68bec63c8d6)

Partial log (click to expand)
```
Wrapping './bin/typeoutfileinfo' and patching shebang '/bin/sh'
Wrapping './bin/ulqda' and patching shebang '/usr/bin/perl'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
Wrapping './bin/urlbst' and patching shebang '/usr/bin/perl -w'
Wrapping './bin/vpe' and patching weird perl shebang
Wrapping './bin/vpl2ovp' and patching shebang '/usr/bin/perl'
Wrapping './bin/vpl2vpl' and patching shebang '/usr/bin/perl'
Wrapping './bin/xhlatex' and patching shebang '/bin/sh'
Wrapping './bin/yplan' and patching shebang '/usr/bin/perl'
/nix/store/m3dy3b6hqkamlsq8x4y93znn9sjdjzhg-texlive-combined-full-2017
```

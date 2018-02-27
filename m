From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luatex: patch to fix crash w/gcc7
Date: Tue, 27 Feb 2018 17:49:16 +0000
Message-ID: <35887.c368965592@nixpkgs.nixlore.dev>
In-Reply-To: <35887@nixpkgs.nixlore.dev>
References: <35887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35887#issuecomment-368965592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35887&attempt_id=795729d1-d4fb-46ee-89de-e218496592cc)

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
/nix/store/m51a4pa928qgrni0gx2vfry74wfdf5ch-texlive-combined-full-2017
```

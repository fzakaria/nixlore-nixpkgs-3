From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: disable SSE2 extension
Date: Sun, 18 Nov 2018 00:55:18 +0000
Message-ID: <50536.c439659046@nixpkgs.nixlore.dev>
In-Reply-To: <50536@nixpkgs.nixlore.dev>
References: <50536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50536#issuecomment-439659046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50536&attempt_id=6d1d0cb7-7310-46db-bbae-6b8f8cab9522)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/Redirect
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/MemParse
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/SAXCount
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/SAX2Print
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/lib/libxerces-c-3.2.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/lib  /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2
checking for references to /build in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2...
/nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2
```

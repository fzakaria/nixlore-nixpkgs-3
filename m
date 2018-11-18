From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: disable SSE2 extension
Date: Sun, 18 Nov 2018 01:42:08 +0000
Message-ID: <50536.c439660938@nixpkgs.nixlore.dev>
In-Reply-To: <50536@nixpkgs.nixlore.dev>
References: <50536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50536#issuecomment-439660938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50536&attempt_id=41bc04d0-045a-467b-a8eb-4ab4707a116d)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/DOMPrint
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/SAX2Count
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/SEnumVal
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/CreateDOMDocument
shrinking /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin/EnumVal
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/lib  /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2
checking for references to /build in /nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2...
/nix/store/15fmpmxv277jd97q1hgzryhb50ly2v5j-xerces-c-3.2.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian_1_2_22: fix build
Date: Tue, 21 Aug 2018 09:38:18 +0000
Message-ID: <45424.c414614716@nixpkgs.nixlore.dev>
In-Reply-To: <45424@nixpkgs.nixlore.dev>
References: <45424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45424#issuecomment-414614716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45424&attempt_id=8c2bdfb7-0c57-4388-9619-8bca5e2649b4)

Attempted: xapian_1_2_22

Partial log (click to expand)
```
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbi6r54r786jsnmhak6zdfjba20fsgpz-xapian-1.2.22/lib  /nix/store/gbi6r54r786jsnmhak6zdfjba20fsgpz-xapian-1.2.22/bin
patching script interpreter paths in /nix/store/gbi6r54r786jsnmhak6zdfjba20fsgpz-xapian-1.2.22
/nix/store/gbi6r54r786jsnmhak6zdfjba20fsgpz-xapian-1.2.22/bin/xapian-config: interpreter directive changed from "/bin/sh" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/b3azwj730vcizfiy1nd5wl0s54gbmban-xapian-1.2.22-man/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/b3azwj730vcizfiy1nd5wl0s54gbmban-xapian-1.2.22-man
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/249a6jqhjch3akld3gp5q45v141g8yh7-xapian-1.2.22-doc
/nix/store/gbi6r54r786jsnmhak6zdfjba20fsgpz-xapian-1.2.22
```

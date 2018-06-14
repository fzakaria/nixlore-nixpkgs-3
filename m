From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable using klaus with uwsgi
Date: Thu, 14 Jun 2018 06:16:22 +0000
Message-ID: <41968.c397183434@nixpkgs.nixlore.dev>
In-Reply-To: <41968@nixpkgs.nixlore.dev>
References: <41968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41968#issuecomment-397183434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41968&attempt_id=45fcda14-dfbf-4503-8528-eebeff0a7bcc)

Attempted: klaus

Partial log (click to expand)
```
Successfully installed klaus-1.2.2
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2/lib  /nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2/bin
patching script interpreter paths in /nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2
checking for references to /build in /nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2...
wrapping `/nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2/bin/klaus'...
/nix/store/jssqc55kk10bqgwgygwwz4v0j5wc8hg1-python2.7-klaus-1.2.2
```

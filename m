From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Tue, 21 Aug 2018 19:35:45 +0000
Message-ID: <45186.c414795520@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-414795520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=93554b1f-54bb-45f8-bb91-299fe38fce50)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/lib/python2.7/site-packages/mercurial/thirdparty/zope/interface/_zope_interface_coptimizations.so
shrinking /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/lib/python2.7/site-packages/mercurial/zstd.so
gzipping man pages under /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/share/man/
/nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip is /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip
stripping (with command /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip and flags -S) in /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/lib  /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/bin
patching script interpreter paths in /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7
/nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/zkmw78dkq6zg6cizlgs2jablj6f1j5ab-python-2.7.15/bin/python"
checking for references to /build in /nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7...
wrapping `/nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/s0n564njn473mz4194m4js5cqgwak6y7-mercurial-4.7
```

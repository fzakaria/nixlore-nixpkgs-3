From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.1 -> 4.7.2
Date: Wed, 03 Oct 2018 16:47:35 +0000
Message-ID: <47759.c426710966@nixpkgs.nixlore.dev>
In-Reply-To: <47759@nixpkgs.nixlore.dev>
References: <47759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47759#issuecomment-426710966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47759&attempt_id=03a75ee3-73e4-43f0-a5bb-db21b364bbea)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/lib/python2.7/site-packages/mercurial/thirdparty/zope/interface/_zope_interface_coptimizations.so
shrinking /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/lib  /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2
/nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2...
wrapping `/nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2/bin/.hg-wrapped'...
/nix/store/ic9qicy4yqn16c866xm4bfra8sv2j6pa-mercurial-4.7.2
```

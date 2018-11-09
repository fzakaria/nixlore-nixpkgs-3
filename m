From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.2 -> 4.8
Date: Fri, 09 Nov 2018 17:16:12 +0000
Message-ID: <50037.c437429618@nixpkgs.nixlore.dev>
In-Reply-To: <50037@nixpkgs.nixlore.dev>
References: <50037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50037#issuecomment-437429618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50037&attempt_id=e0793237-c09a-4cf2-8ee9-904126408baa)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/lib/python2.7/site-packages/mercurial/thirdparty/zope/interface/_zope_interface_coptimizations.so
shrinking /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/lib  /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/bin
patching script interpreter paths in /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8
/nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8...
wrapping `/nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8/bin/.hg-wrapped'...
/nix/store/2yn22pdy1q7pwiyblj9ljrman16a91j3-mercurial-4.8
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurialFull: 4.5.2 -> 4.6.2
Date: Sat, 21 Jul 2018 22:23:18 +0000
Message-ID: <43929.c406827214@nixpkgs.nixlore.dev>
In-Reply-To: <43929@nixpkgs.nixlore.dev>
References: <43929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43929#issuecomment-406827214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43929&attempt_id=6dc25093-ee60-4276-98c0-d7d85cd15134)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/lib  /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/bin
patching script interpreter paths in /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2
/nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
checking for references to /build in /nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2...
wrapping `/nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2/bin/.hg-wrapped'...
/nix/store/zzkgpmh55x6fy1c8vq2g0kha4z6z9l96-mercurial-4.6.2
```

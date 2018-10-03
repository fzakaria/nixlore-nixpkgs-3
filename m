From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.1 -> 4.7.2
Date: Wed, 03 Oct 2018 14:09:57 +0000
Message-ID: <47759.c426651769@nixpkgs.nixlore.dev>
In-Reply-To: <47759@nixpkgs.nixlore.dev>
References: <47759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47759#issuecomment-426651769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47759&attempt_id=31a4ef51-b99c-484d-a762-54218ce0cf08)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/lib/python2.7/site-packages/mercurial/cext/bdiff.so
shrinking /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/lib  /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2
/nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/25z9ppmwr6pjy039lkfywabg422clgn6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2...
wrapping `/nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2/bin/.hg-wrapped'...
/nix/store/c2wm4qawhzxcc0xswmc5k41rk12jd53k-mercurial-4.7.2
```

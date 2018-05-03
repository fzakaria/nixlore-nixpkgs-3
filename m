From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 00:41:23 +0000
Message-ID: <39894.c386163307@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386163307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=a905eea1-06c7-4ff6-a464-5d242b9d0f8f)

Attempted: go

Partial log (click to expand)
```
shrinking /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/share/man/
strip is /nix/store/33a7q61ava6s0i9vfg7j51fsaa1nbkn1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/lib  /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2
/nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p2c4kdf0d2ghh7pi83d6jhh69c9cf021-python-2.7.14/bin/python"
checking for references to /build in /nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2...
wrapping `/nix/store/04j6fw1jzxqycb1iwj8nlcrhn36zp4nb-mercurial-4.5.2/bin/.hg-wrapped'...
cannot build derivation '/nix/store/w0lwrynr15nylcmy0dh028w2g8kng5xa-go-1.10.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w0lwrynr15nylcmy0dh028w2g8kng5xa-go-1.10.2.drv' failed
```

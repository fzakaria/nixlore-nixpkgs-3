From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.41 -> 2.42
Date: Tue, 25 Sep 2018 14:50:52 +0000
Message-ID: <47329.c424375588@nixpkgs.nixlore.dev>
In-Reply-To: <47329@nixpkgs.nixlore.dev>
References: <47329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47329#issuecomment-424375588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47329&attempt_id=105dcce2-f0e5-4a7d-ba8d-c4da46451e7e)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42
shrinking /nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42/bin/.chromedriver-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42/bin
patching script interpreter paths in /nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42
checking for references to /build in /nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42...
/nix/store/v639rrz6b5kl9ksysr98g88dpgqi0n4n-chromedriver-2.42
```

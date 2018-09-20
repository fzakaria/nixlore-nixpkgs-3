From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9 -> 2.0.9.4
Date: Thu, 20 Sep 2018 22:43:25 +0000
Message-ID: <47072.c423357878@nixpkgs.nixlore.dev>
In-Reply-To: <47072@nixpkgs.nixlore.dev>
References: <47072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47072#issuecomment-423357878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47072&attempt_id=061a4b24-cc3a-46d6-8336-3002be022f13)

Attempted: deepin.dtkcore

Partial log (click to expand)
```
shrinking /nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4/lib/libdtk-2.0.6/DCore/bin/deepin-os-release
shrinking /nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4/lib/libdtkcore.so.2.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4/lib
patching script interpreter paths in /nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4
checking for references to /build in /nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4...
wrapping `/nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4/lib/dtk2/dtk-translate.py'...
wrapping `/nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4/lib/dtk2/dtk-license.py'...
postPatchMkspecs
/nix/store/4c02z8l099bz6dlla7qaq7bgw0qikm39-dtkcore-2.0.9.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.cairocffi:_0.7.2_=E2=86=92_0.8.0?=
Date: Sun, 25 Feb 2018 08:03:29 +0000
Message-ID: <35527.c368290958@nixpkgs.nixlore.dev>
In-Reply-To: <35527@nixpkgs.nixlore.dev>
References: <35527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35527#issuecomment-368290958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35527&attempt_id=7c25a07f-654d-4fb1-bdea-06f2e5294e94)

Partial log (click to expand)
```
gzipping man pages under /nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/lib  /nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin 
patching script interpreter paths in /nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7
/nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin/iqshell: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-qtile-0.10.7.drv-0 in /nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7...
wrapping `/nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin/qtile-run'...
wrapping `/nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin/.qtile-wrapped'...
wrapping `/nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin/qtile-top'...
wrapping `/nix/store/7xmpzcyv6ir3l9x1xxykg2s93l5xmi3w-qtile-0.10.7/bin/qshell'...
```

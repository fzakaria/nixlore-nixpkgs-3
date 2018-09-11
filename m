From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyowm: fix python3 build
Date: Tue, 11 Sep 2018 22:09:28 +0000
Message-ID: <46549.c420442895@nixpkgs.nixlore.dev>
In-Reply-To: <46549@nixpkgs.nixlore.dev>
References: <46549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46549#issuecomment-420442895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46549&attempt_id=7df7767c-34ba-4acd-b0f8-fdd988cc69bd)

Attempted: python36Packages.pyowm, python27Packages.pyowm

Partial log (click to expand)
```
Successfully installed pyowm-2.9.0
/build/pyowm-2.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hrlrjyz9lk5d2gl48idbmyv2p8gary1a-python3.6-pyowm-2.9.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrlrjyz9lk5d2gl48idbmyv2p8gary1a-python3.6-pyowm-2.9.0/lib
patching script interpreter paths in /nix/store/hrlrjyz9lk5d2gl48idbmyv2p8gary1a-python3.6-pyowm-2.9.0
checking for references to /build in /nix/store/hrlrjyz9lk5d2gl48idbmyv2p8gary1a-python3.6-pyowm-2.9.0...
/nix/store/hrlrjyz9lk5d2gl48idbmyv2p8gary1a-python3.6-pyowm-2.9.0
/nix/store/9y8lpc298scvvzlc7f2xzp8nwp6wbarm-python2.7-pyowm-2.9.0
```

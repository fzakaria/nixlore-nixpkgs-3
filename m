From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Tue, 27 Feb 2018 17:30:16 +0000
Message-ID: <35162.c368959388@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-368959388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=cffc8667-da99-4f2e-8054-3458ecf92533)

Partial log (click to expand)
```
tests/test_cmd2.py ...................................................s. [ 30%]
....................................................                     [ 52%]
tests/test_completion.py .....................................           [ 68%]
....................................................                     [ 52%]
tests/test_completion.py .....................................           [ 68%]
tests/test_parsing.py .......................................            [ 85%]
tests/test_parsing.py .................................ssss..            [ 85%]
building of '/nix/store/b400dxdv5s585xwh08gx7r0ix8flrvq3-python2.7-cmd2-0.8.0.drv' timed out after 3200 seconds
building of '/nix/store/79ybcy58w8ackxdbdavm62ynxwkzfddg-python3.6-cmd2-0.8.0.drv' timed out after 3200 seconds
[31;1merror:[0m build of '/nix/store/79ybcy58w8ackxdbdavm62ynxwkzfddg-python3.6-cmd2-0.8.0.drv', '/nix/store/b400dxdv5s585xwh08gx7r0ix8flrvq3-python2.7-cmd2-0.8.0.drv' failed
```

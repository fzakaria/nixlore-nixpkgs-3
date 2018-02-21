From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 21 Feb 2018 02:49:53 +0000
Message-ID: <35162.c367196673@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-367196673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=faf6b6ce-b809-4d27-ac1b-8ebe79235895)

Partial log (click to expand)
```
tests/test_cmd2.py ...................................................s. [ 30%]
tests/test_cmd2.py ...................................................s. [ 30%]
....................................................                     [ 52%]
tests/test_completion.py .....................................           [ 68%]
....................................................                     [ 52%]
tests/test_completion.py .....................................           [ 68%]
tests/test_parsing.py .......................................            [ 85%]
building of '/nix/store/9pnx542qrzh7v0ksqbr84rb1zz7a1mjb-python2.7-cmd2-0.8.0.drv' timed out after 3200 seconds
building of '/nix/store/2pis62rkg8laghqxinf8w4r5r29vna63-python3.6-cmd2-0.8.0.drv' timed out after 3200 seconds
[31;1merror:[0m build of '/nix/store/2pis62rkg8laghqxinf8w4r5r29vna63-python3.6-cmd2-0.8.0.drv', '/nix/store/9pnx542qrzh7v0ksqbr84rb1zz7a1mjb-python2.7-cmd2-0.8.0.drv' failed
```

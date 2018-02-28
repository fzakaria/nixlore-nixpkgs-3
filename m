From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 28 Feb 2018 14:15:47 +0000
Message-ID: <35162.c369252113@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-369252113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=3ee64958-308c-4ef9-83ca-4afaea61a49d)

Partial log (click to expand)
```
tests/test_argparse.py ..................                                [  7%]
tests/test_cmd2.py ...................................................s. [ 30%]
....................................................                     [ 52%]
tests/test_completion.py .....................................           [ 68%]
tests/test_parsing.py .................................ssss..            [ 85%]
tests/test_transcript.py ...................................             [100%]

============================== 1 tests deselected ==============================
============ 229 passed, 5 skipped, 1 deselected in 1179.23 seconds ============
/nix/store/2x5ivpx6ibj76swc0cj4sszhl6is9xd6-python2.7-cmd2-0.8.0
```

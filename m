From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Sat, 14 Jul 2018 19:45:22 +0000
Message-ID: <41934.c405045549@nixpkgs.nixlore.dev>
In-Reply-To: <41934@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#issuecomment-405045549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41934&attempt_id=27312be2-29e6-411c-9f51-f58a6d63b533)

Attempted: python36Packages.cmd2_9, python36Packages.cmd2_8, python27Packages.cmd2_8

Partial log (click to expand)
```
.......................                                                  [ 60%]
tests/test_parsing.py .................................................. [ 72%]
.................................................................        [ 87%]
tests/test_pyscript.py ........................                          [ 93%]
tests/test_transcript.py ...........................                     [100%]

==================== 407 passed, 10 skipped in 7.83 seconds ====================
/nix/store/8ywxh437i4svh6jg9lzak8j4hxxcs4aq-python3.6-cmd2-0.9.1
/nix/store/0py9v84j2q3k4g5f7qmhzp5jari7r6wa-python3.6-cmd2-0.8.0
/nix/store/qf4ngs2xb4pz2qm6bk8hx5idywjbkdvm-python2.7-cmd2-0.8.0
```

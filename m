From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Tue, 06 Mar 2018 09:11:44 +0000
Message-ID: <36228.c370713570@nixpkgs.nixlore.dev>
In-Reply-To: <36228@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#issuecomment-370713570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36228&attempt_id=b3d6fb4d-b0e4-4248-9a01-62b8a8020a34)

Partial log (click to expand)
```
tests/test_robotparser.py ss                                             [ 48%]
tests/test_robotstxt.py .................                                [ 60%]
tests/test_strformat.py ................                                 [ 71%]
tests/test_updater.py s                                                  [ 71%]
tests/test_url.py ....s..........s.....................                  [ 96%]
tests/test_urlbuild.py ....                                              [ 99%]
tests/logger/test_csvlog.py .                                            [100%]

=================== 139 passed, 10 skipped in 19.75 seconds ====================
/nix/store/l8j20q7zb191a1x4071lwv111kdfgk17-LinkChecker-9.3.1
```

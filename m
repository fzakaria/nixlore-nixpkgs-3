From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Sat, 14 Jul 2018 15:50:35 +0000
Message-ID: <43442.c405031898@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-405031898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43442&attempt_id=cb70fe48-ed8c-4801-9476-fe895434ef36)

Attempted: python

Partial log (click to expand)
```
0:51:15 load avg: 4.05 [229/399] test_nntplib
0:51:16 load avg: 4.05 [230/399] test_normalization
0:51:17 load avg: 4.05 [231/399] test_ntpath
0:51:19 load avg: 4.05 [232/399] test_old_mailbox
0:51:20 load avg: 3.96 [233/399] test_openpty
0:51:21 load avg: 3.96 [234/399] test_operator
0:51:22 load avg: 3.96 [235/399] test_optparse
0:51:25 load avg: 3.89 [236/399] test_ordered_dict
building of '/nix/store/hlg12sic6d2wb05zg4bnwr3w8j1mbxb7-python-2.7.15.drv' timed out after 3600 seconds
error: build of '/nix/store/hlg12sic6d2wb05zg4bnwr3w8j1mbxb7-python-2.7.15.drv' failed
```

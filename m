From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.keyrings-alt: 2.3 -> 3.1
Date: Sun, 27 May 2018 17:32:14 +0000
Message-ID: <41140.c392349528@nixpkgs.nixlore.dev>
In-Reply-To: <41140@nixpkgs.nixlore.dev>
References: <41140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41140#issuecomment-392349528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41140&attempt_id=ace79e5e-03c6-4b89-84b2-e0f2c79067c0)

Attempted: python2.pkgs.keyrings-alt, python3.pkgs.keyrings-alt

Partial log (click to expand)
```

==================== 49 passed, 164 skipped in 8.90 seconds ====================
tests/test_keyczar.py ......                                             [ 63%]
tests/test_multi.py .....                                                [ 66%]
tests/test_pyfs.py .ssssssssssssssssssssssssssssssssssssssssssssssssssss [ 91%]
sssssssssssssssssss                                                      [100%]

==================== 49 passed, 164 skipped in 9.93 seconds ====================
/nix/store/kb5p4jpgg1hnmgrxbxdyy1n4d2i829ql-python2.7-keyrings.alt-3.1
/nix/store/r8f7x778scpid4hgr5by0sagxiabrr4x-python3.6-keyrings.alt-3.1
```

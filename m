From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Thu, 01 Nov 2018 02:07:02 +0000
Message-ID: <49339.c434906960@nixpkgs.nixlore.dev>
In-Reply-To: <49339@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#issuecomment-434906960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49339&attempt_id=85ab8d16-ca84-44c8-9dd8-8b5e7c64a811)

Attempted: python2Packages.zstd, python3Packages.zstd

Partial log (click to expand)
```
collected 16 items

pytestcachePhase
tests/test_compress.py ........s..ss                                     [ 81%]
tests/test_version.py s..                                                [100%]

===================== 12 passed, 4 skipped in 0.11 seconds =====================
pytestcachePhase
/nix/store/y4mwby2lkva9i1bxwi9y6cj4j33bysr9-python2.7-zstd-1.3.5.1
/nix/store/gap9fwnky5za6z7kym7blkx3x8ykkhkf-python3.6-zstd-1.3.5.1
```

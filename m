From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Tue, 20 Nov 2018 19:36:18 +0000
Message-ID: <50634.c440403261@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-440403261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50634&attempt_id=bb8f1695-ff7b-49a0-b1a6-2c4061abd676)

Attempted: pythonPackages.magic-wormhole, python3Packages.magic-wormhole

Partial log (click to expand)
```
test_eventually ... ok
test_flush (wormhole.test.test_eventual.Eventual)
test_flush ... ok

----------------------------------------------------------------------
Ran 318 tests in 31.291s

OK
/nix/store/pmchc6qbbfvsjqrnav1g45mkpn85zcpl-python2.7-magic-wormhole-0.11.2
/nix/store/f6rdq4sawb50w7xnv2mmmafr54zkwcpg-python3.7-magic-wormhole-0.11.2
```

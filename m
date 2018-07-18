From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bittornado: init at unstable-2018-02-09
Date: Wed, 18 Jul 2018 21:59:25 +0000
Message-ID: <43770.c406087512@nixpkgs.nixlore.dev>
In-Reply-To: <43770@nixpkgs.nixlore.dev>
References: <43770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43770#issuecomment-406087512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43770&attempt_id=ffc64775-ffbb-490b-b3f9-710c45519337)

Attempted: bittornado

Partial log (click to expand)
```
test_parseargs (BitTornado.tests.test_parseargs.ParseArgsTest) ... ok
test_bdecode (BitTornado.tests.test_bencode.CodecTests)
Test decoding of valid and erroneous sample strings ... ok
test_bencode (BitTornado.tests.test_bencode.CodecTests)
Test encoding of encodable and unencodable data structures ... ok

----------------------------------------------------------------------
Ran 139 tests in 0.295s

OK
```

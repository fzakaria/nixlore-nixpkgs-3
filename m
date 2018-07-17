From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.4.1 -> 2.5.0
Date: Tue, 17 Jul 2018 13:25:22 +0000
Message-ID: <43663.c405580706@nixpkgs.nixlore.dev>
In-Reply-To: <43663@nixpkgs.nixlore.dev>
References: <43663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43663#issuecomment-405580706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43663&attempt_id=504d83fe-535b-4dab-bca4-3f164747e122)

Attempted: esptool

Partial log (click to expand)
```
test_SECP256k1_5 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_SECP256k1_6 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_randrange (ecdsa.test_pyecdsa.Util) ... ok
test_trytryagain (ecdsa.test_pyecdsa.Util) ... ok

----------------------------------------------------------------------
Ran 47 tests in 11.162s

OK
/nix/store/1ajlqi9hn85k0ravidwb0jag0v5f1vac-esptool-2.5.0
```

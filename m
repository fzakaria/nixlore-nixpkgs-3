From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.3.1 -> 2.4.1
Date: Tue, 26 Jun 2018 23:04:33 +0000
Message-ID: <42632.c400490354@nixpkgs.nixlore.dev>
In-Reply-To: <42632@nixpkgs.nixlore.dev>
References: <42632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42632#issuecomment-400490354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42632&attempt_id=68ab48ff-fccf-4a65-9745-7a6efe0c03db)

Attempted: esptool

Partial log (click to expand)
```
test_SECP256k1_5 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_SECP256k1_6 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_randrange (ecdsa.test_pyecdsa.Util) ... ok
test_trytryagain (ecdsa.test_pyecdsa.Util) ... ok

----------------------------------------------------------------------
Ran 47 tests in 8.837s

OK
/nix/store/zf93j86nd0ia06yymyzq3fzsvbxqzi7y-esptool-2.4.1
```

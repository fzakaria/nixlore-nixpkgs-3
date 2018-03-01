From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esptool: 2.1 -> 2.3.1
Date: Thu, 01 Mar 2018 11:31:53 +0000
Message-ID: <36159.c369563856@nixpkgs.nixlore.dev>
In-Reply-To: <36159@nixpkgs.nixlore.dev>
References: <36159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36159#issuecomment-369563856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36159&attempt_id=100bfc01-d7b9-4f8e-93a8-f77995507b22)

Partial log (click to expand)
```
test_SECP256k1_5 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_SECP256k1_6 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_randrange (ecdsa.test_pyecdsa.Util) ... ok
test_trytryagain (ecdsa.test_pyecdsa.Util) ... ok

----------------------------------------------------------------------
Ran 47 tests in 11.911s

OK
/nix/store/4giidf57y6rwbip00kis7271nys9ih9f-esptool-2.3.1
```

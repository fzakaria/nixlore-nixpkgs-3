From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esptool: 2.1 -> 2.3.1
Date: Thu, 01 Mar 2018 11:32:22 +0000
Message-ID: <36159.c369563966@nixpkgs.nixlore.dev>
In-Reply-To: <36159@nixpkgs.nixlore.dev>
References: <36159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36159#issuecomment-369563966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36159&attempt_id=3c022b66-2398-48de-991e-3ce659e9dc10)

Partial log (click to expand)
```
test_SECP256k1_5 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_SECP256k1_6 (ecdsa.test_pyecdsa.RFC6979) ... ok
test_randrange (ecdsa.test_pyecdsa.Util) ... ok
test_trytryagain (ecdsa.test_pyecdsa.Util) ... ok

----------------------------------------------------------------------
Ran 47 tests in 53.428s

OK
/nix/store/xiq88pbz440da8rrzcw6rpfk2wzk9ks5-esptool-2.3.1
```

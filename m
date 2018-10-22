From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bitarray: init at 0.8.3
Date: Mon, 22 Oct 2018 21:47:23 +0000
Message-ID: <48842.c432001448@nixpkgs.nixlore.dev>
In-Reply-To: <48842@nixpkgs.nixlore.dev>
References: <48842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48842#issuecomment-432001448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48842&attempt_id=2b39f0fb-48de-4612-bbab-0af300a9fb92)

Attempted: python2Packages.bitarray, python3Packages.bitarray

Partial log (click to expand)
```
test_int (bitarray.test_bitarray.ToObjectsTests) ... ok
test_list (bitarray.test_bitarray.ToObjectsTests) ... ok
test_tuple (bitarray.test_bitarray.ToObjectsTests) ... ok

----------------------------------------------------------------------
Ran 135 tests in 3.521s

OK
/nix/store/xd0g8n5mjg40vk562vglnn7qajlrcvbs-python2.7-bitarray-0.8.3
/nix/store/jy2l28943pdpq0lq78qlk9c6gbcb4chq-python3.6-bitarray-0.8.3
```

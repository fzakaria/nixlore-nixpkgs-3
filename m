From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bitarray: init at 0.8.3
Date: Mon, 22 Oct 2018 21:47:54 +0000
Message-ID: <48842.c432001618@nixpkgs.nixlore.dev>
In-Reply-To: <48842@nixpkgs.nixlore.dev>
References: <48842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48842#issuecomment-432001618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48842&attempt_id=a0c16fa1-73c5-4764-af6e-794984aa4dc8)

Attempted: python2Packages.bitarray, python3Packages.bitarray

Partial log (click to expand)
```
test_int (bitarray.test_bitarray.ToObjectsTests) ... ok
test_list (bitarray.test_bitarray.ToObjectsTests) ... ok
test_tuple (bitarray.test_bitarray.ToObjectsTests) ... ok

----------------------------------------------------------------------
Ran 135 tests in 1.740s

OK
/nix/store/qzi3x131b2xmdyvj2i5z9sfad9jzfz00-python2.7-bitarray-0.8.3
/nix/store/zd2zn3k8q9q1zybxs1wdvfxzbfaqv2in-python3.6-bitarray-0.8.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spglib:1.10.3.75->1.10.4.1 | Fix failing tests
Date: Thu, 02 Aug 2018 12:14:18 +0000
Message-ID: <44352.c409905468@nixpkgs.nixlore.dev>
In-Reply-To: <44352@nixpkgs.nixlore.dev>
References: <44352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44352#issuecomment-409905468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44352&attempt_id=0681f3d4-68b5-4da8-b562-92bf35516d4f)

Attempted: python36Packages.spglib, python27Packages.spglib

Partial log (click to expand)
```

OK
test_standardize_cell_to_primitive (test_spglib.TestSpglib) ... ok

----------------------------------------------------------------------
Ran 18 tests in 222.091s

OK
/nix/store/gdb3qh8hwnp7xjyiml131vsbw1p5cf5w-python3.6-spglib-1.10.4.1
/nix/store/5l2118pxlj7mplv89kllsxxap55azbvs-python2.7-spglib-1.10.4.1
```

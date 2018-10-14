From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.9.9 -> 0.9.10
Date: Sun, 14 Oct 2018 05:01:46 +0000
Message-ID: <48373.c429596912@nixpkgs.nixlore.dev>
In-Reply-To: <48373@nixpkgs.nixlore.dev>
References: <48373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48373#issuecomment-429596912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48373&attempt_id=d3e42729-dae0-497f-b0ad-fcf5e7defe2b)

Attempted: khal

Partial log (click to expand)
```

        new_etag = vdir.get_etag_from_file(fpath)

>       assert old_etag != new_etag
E       AssertionError: assert '1539493303133004544.000000000' != '1539493303133004544.000000000'

tests/vdir_test.py:69: AssertionError
=============== 1 failed, 272 passed, 2 xfailed in 38.41 seconds ===============
builder for '/nix/store/v0gydaai7kpmsr84b5n77j4w332w357f-khal-0.9.10.drv' failed with exit code 1
error: build of '/nix/store/v0gydaai7kpmsr84b5n77j4w332w357f-khal-0.9.10.drv' failed
```

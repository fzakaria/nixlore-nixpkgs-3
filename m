From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: add zsh completion
Date: Tue, 04 Sep 2018 10:43:30 +0000
Message-ID: <46034.c418321679@nixpkgs.nixlore.dev>
In-Reply-To: <46034@nixpkgs.nixlore.dev>
References: <46034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46034#issuecomment-418321679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46034&attempt_id=ea8e9286-0f70-4a52-aa52-fd112319e6e9)

Attempted: khal

Partial log (click to expand)
```

        new_etag = vdir.get_etag_from_file(fpath)

>       assert old_etag != new_etag
E       AssertionError: assert '1536057802146153728.000000000' != '1536057802146153728.000000000'

tests/vdir_test.py:69: AssertionError
============== 1 failed, 273 passed, 1 xfailed in 115.88 seconds ===============
builder for '/nix/store/4psj65a1gazc7i1zzb1fcybahqi7ldv0-khal-0.9.9.drv' failed with exit code 1
error: build of '/nix/store/4psj65a1gazc7i1zzb1fcybahqi7ldv0-khal-0.9.9.drv' failed
```

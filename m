From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 1.10.3 -> 1.11.0
Date: Wed, 03 Oct 2018 12:03:17 +0000
Message-ID: <47739.c426611354@nixpkgs.nixlore.dev>
In-Reply-To: <47739@nixpkgs.nixlore.dev>
References: <47739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47739#issuecomment-426611354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47739&attempt_id=3afece33-c340-4ba9-824f-24e8dd98abc8)

Attempted: pgcli

Partial log (click to expand)
```
...................................x.................................... [ 94%]
......................................................                   [ 96%]
tests/parseutils/test_ctes.py ..............                             [ 97%]
tests/parseutils/test_function_metadata.py .                             [ 97%]
tests/parseutils/test_parseutils.py ....................X............... [ 98%]
...............................                                          [100%]

 2425 passed, 100 skipped, 3 deselected, 1 xfailed, 1 xpassed in 18.65 seconds =
pytestcachePhase
/nix/store/vw7d3c9xy7w21f8sybaz06cmj4vycl3z-pgcli-1.11.0
```

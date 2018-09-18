From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 1.6.0 -> 1.10.3, pythonPackages.pgspecial: 1.8.0 -> 1.11.2
Date: Tue, 18 Sep 2018 11:24:36 +0000
Message-ID: <46823.c422355961@nixpkgs.nixlore.dev>
In-Reply-To: <46823@nixpkgs.nixlore.dev>
References: <46823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46823#issuecomment-422355961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46823&attempt_id=92efeff3-7e1b-4b47-90f0-e1e6d2e41d7b)

Attempted: pgcli

Partial log (click to expand)
```
tests/test_sqlcompletion.py ............................................ [ 91%]
...................................x.................................... [ 94%]
......................................................                   [ 96%]
tests/parseutils/test_ctes.py ..............                             [ 97%]
tests/parseutils/test_function_metadata.py .                             [ 97%]
tests/parseutils/test_parseutils.py ....................X............... [ 98%]
...............................                                          [100%]

 2404 passed, 100 skipped, 3 deselected, 1 xfailed, 1 xpassed in 18.64 seconds =
/nix/store/vn01r6m3dmc3ajzywgracd3j7z7vf6s1-pgcli-1.10.3
```

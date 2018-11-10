From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.brotli: 1.0.5 -> 1.0.7
Date: Sat, 10 Nov 2018 13:51:06 +0000
Message-ID: <50169.c437585220@nixpkgs.nixlore.dev>
In-Reply-To: <50169@nixpkgs.nixlore.dev>
References: <50169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50169#issuecomment-437585220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50169&attempt_id=f8ab56cc-b01a-4ea9-8ccb-b94d146c678a)

Attempted: python36Packages.brotli

Partial log (click to expand)
```
python/tests/compress_test.py .......................................... [ 63%]
......................................                                   [ 73%]
python/tests/compressor_test.py ........................................ [ 84%]
....................                                                     [ 89%]
python/tests/decompress_test.py ...................                      [ 94%]
python/tests/decompressor_test.py ...................                    [100%]

========================= 376 passed in 48.17 seconds ==========================
pytestcachePhase
/nix/store/c9451fn0pfjnnrzfjjg140k5r23isybi-python3.6-brotli-1.0.7
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.brotli: 1.0.5 -> 1.0.7
Date: Sat, 10 Nov 2018 13:55:51 +0000
Message-ID: <50169.c437585526@nixpkgs.nixlore.dev>
In-Reply-To: <50169@nixpkgs.nixlore.dev>
References: <50169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50169#issuecomment-437585526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50169&attempt_id=d300d519-82ab-40d6-b7e2-5b7b30b2ac0d)

Attempted: python36Packages.brotli

Partial log (click to expand)
```
python/tests/compress_test.py .......................................... [ 63%]
......................................                                   [ 73%]
python/tests/compressor_test.py ........................................ [ 84%]
....................                                                     [ 89%]
python/tests/decompress_test.py ...................                      [ 94%]
python/tests/decompressor_test.py ...................                    [100%]

========================= 376 passed in 52.91 seconds ==========================
pytestcachePhase
/nix/store/iimwq935ccy3rqps2iw8vxd3ax1y1wxb-python3.6-brotli-1.0.7
```

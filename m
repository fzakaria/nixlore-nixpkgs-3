From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.brotli: 1.0.5 -> 1.0.7
Date: Sat, 10 Nov 2018 13:52:35 +0000
Message-ID: <50169.c437585320@nixpkgs.nixlore.dev>
In-Reply-To: <50169@nixpkgs.nixlore.dev>
References: <50169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50169#issuecomment-437585320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50169&attempt_id=df0ebb0a-cf6f-4428-b975-1534357caa19)

Attempted: python36Packages.brotli

Partial log (click to expand)
```
python/tests/compress_test.py .......................................... [ 63%]
......................................                                   [ 73%]
python/tests/compressor_test.py ........................................ [ 84%]
....................                                                     [ 89%]
python/tests/decompress_test.py ...................                      [ 94%]
python/tests/decompressor_test.py ...................                    [100%]

========================= 376 passed in 116.50 seconds =========================
pytestcachePhase
/nix/store/2j7dm1as30zgi4qwdkhg57jp2s5kkn2q-python3.6-brotli-1.0.7
```

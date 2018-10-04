From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Thu, 04 Oct 2018 00:27:36 +0000
Message-ID: <47832.c426846268@nixpkgs.nixlore.dev>
In-Reply-To: <47832@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#issuecomment-426846268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47832&attempt_id=73359fb0-dc05-4a9c-b767-12246860c220)

Attempted: arrow-cpp, parquet-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
('Moving built C-extension', 'release/_parquet.so', 'to build path', '/build/apache-arrow-0.10.0/python/pyarrow/_parquet.so')
release/_orc.so
Cython module _orc failure permitted
release/_plasma.so
Cython module _plasma failure permitted
pytestcachePhase
/nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0
/nix/store/mscc8a8xrmvmn596hnfgddkzcb586j7x-parquet-cpp-1.5.0
/nix/store/g8c36lpyksrl73zqxmw58kr9d0rs8rn9-python2.7-pyarrow-0.10.0
/nix/store/yawpixc3wa6492jzg3hkw0jd1p15dq00-python3.6-pyarrow-0.10.0
```

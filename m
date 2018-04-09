From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add arrow-cpp, parquet-cpp, pythonPackages.pyarrow
Date: Mon, 09 Apr 2018 00:22:33 +0000
Message-ID: <38440.c379595141@nixpkgs.nixlore.dev>
In-Reply-To: <38440@nixpkgs.nixlore.dev>
References: <38440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38440#issuecomment-379595141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38440&attempt_id=0c84e010-65ac-4db0-a126-3afc222aee90)

Attempted: arrow-cpp, parquet-cpp, rapidjson

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0
shrinking /nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0/lib/libparquet.so.1.4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0
checking for references to /build in /nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0...
/nix/store/k0jhnzfqyi9yhqccrqq4rrcg3csnjlai-arrow-cpp-0.9.0
/nix/store/k5dxw8l8xnj5xik85ybjmldrxv0bf953-parquet-cpp-1.4.0
/nix/store/460rrd4ibivcwnqjbgym9kx29mhp04yr-rapidjson-1.1.0
```

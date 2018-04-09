From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add arrow-cpp, parquet-cpp, pythonPackages.pyarrow
Date: Mon, 09 Apr 2018 00:31:10 +0000
Message-ID: <38440.c379595746@nixpkgs.nixlore.dev>
In-Reply-To: <38440@nixpkgs.nixlore.dev>
References: <38440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38440#issuecomment-379595746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38440&attempt_id=de34c704-1737-4ae9-a6ef-916c14a919d9)

Attempted: arrow-cpp, parquet-cpp, rapidjson

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0
shrinking /nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0/lib/libparquet.so.1.4.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0
checking for references to /build in /nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0...
/nix/store/y4wf8kwkj1b0mma4pbhfgz7bq1nz1pak-arrow-cpp-0.9.0
/nix/store/d9wp8gkg83d9isqnbcg0mgs1nlma42v7-parquet-cpp-1.4.0
/nix/store/s2c3yd846z7yczkj9j8lmfi1b3yhqzv8-rapidjson-1.1.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 00:14:43 +0000
Message-ID: <37196.c374800375@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374800375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=970ce3ee-a8c7-4057-9f67-c0adca45a07e)

Attempted: arrow-cpp, gflags, parquet-cpp, rapidjson

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0
shrinking /nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0/lib/libparquet.so.1.4.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0
checking for references to /build in /nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0...
/nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0
/nix/store/1gjj5wfp5wrrnxkj8az9w0hahhsxrh0i-gflags-2.2.1
/nix/store/z1ylri3fnd73xqyf1xry0a7ial3mfdy9-parquet-cpp-1.4.0
/nix/store/lcrbga4w0dh69b2kkbii0bvckn6d52as-rapidjson-1.1.0
```

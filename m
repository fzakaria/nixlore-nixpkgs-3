From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add arrow-cpp, parquet-cpp, pythonPackages.pyarrow
Date: Mon, 09 Apr 2018 00:23:27 +0000
Message-ID: <38440.c379595202@nixpkgs.nixlore.dev>
In-Reply-To: <38440@nixpkgs.nixlore.dev>
References: <38440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38440#issuecomment-379595202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38440&attempt_id=5f24db3d-85d9-48ea-90bb-7221b0d9803e)

Attempted: arrow-cpp, parquet-cpp, rapidjson

Partial log (click to expand)
```
-- Installing: /nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0/include/parquet/util/memory.h
-- Installing: /nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0/include/parquet/util/stopwatch.h
-- Installing: /nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0/include/parquet/util/visibility.h
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0
/nix/store/gccck1c5wwy1p2f11v9mbc7yqlgvnxfc-arrow-cpp-0.9.0
/nix/store/f879dxxdmnlivlcklcq79h5xmvcq3k7c-parquet-cpp-1.4.0
/nix/store/4jlfckrah5pwyxmppdzs64vaa3aywq16-rapidjson-1.1.0
```

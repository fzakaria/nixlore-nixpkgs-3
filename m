From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 04 Apr 2018 19:43:09 +0000
Message-ID: <37196.c378721618@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-378721618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=c6a746be-1cc5-48a8-a477-a21f6d8a7019)

Attempted: arrow-cpp, parquet-cpp, rapidjson

Partial log (click to expand)
```
-- Installing: /nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0/include/parquet/util/memory.h
-- Installing: /nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0/include/parquet/util/stopwatch.h
-- Installing: /nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0/include/parquet/util/visibility.h
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0
/nix/store/gccck1c5wwy1p2f11v9mbc7yqlgvnxfc-arrow-cpp-0.9.0
/nix/store/h94bngvyv5lxb79ax743pgazdk7xr2n2-parquet-cpp-1.4.0
/nix/store/4jlfckrah5pwyxmppdzs64vaa3aywq16-rapidjson-1.1.0
```

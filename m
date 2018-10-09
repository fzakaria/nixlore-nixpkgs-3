From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Tue, 09 Oct 2018 20:36:57 +0000
Message-ID: <48066.c428342288@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-428342288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=717c4f99-ebfd-444c-aebd-8d8a8c68fdf5)

Attempted: arrow-cpp

Partial log (click to expand)
```
         51 - parquet-types-test (BAD_COMMAND)
         52 - parquet-reader-test (BAD_COMMAND)
         53 - parquet-schema-test (BAD_COMMAND)
         54 - parquet-arrow-schema-test (BAD_COMMAND)
         55 - parquet-arrow-reader-writer-test (BAD_COMMAND)
         56 - parquet-comparison-test (BAD_COMMAND)
         57 - parquet-memory-test (BAD_COMMAND)
Errors while running CTest
builder for '/nix/store/nwnpikv0sn9768h6bayl48zdjfd8rdkc-arrow-cpp-0.11.0.drv' failed with exit code 8
error: build of '/nix/store/nwnpikv0sn9768h6bayl48zdjfd8rdkc-arrow-cpp-0.11.0.drv' failed
```

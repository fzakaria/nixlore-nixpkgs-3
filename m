From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monetdb: init at 11.29.3
Date: Thu, 26 Apr 2018 19:36:01 +0000
Message-ID: <39306.c384764276@nixpkgs.nixlore.dev>
In-Reply-To: <39306@nixpkgs.nixlore.dev>
References: <39306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39306#issuecomment-384764276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39306&attempt_id=f0d3def1-a649-4464-835d-d7a47eaf1b40)

Attempted: monetdb

Partial log (click to expand)
```
shrinking /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/lib/monetdb5/lib_opt_sql_append.so
shrinking /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/lib/libbat.so.16.0.1
shrinking /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/lib/libmapi.so.10.0.0
shrinking /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/lib/libstream.so.11.0.0
gzipping man pages under /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/lib  /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3/bin
patching script interpreter paths in /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3
checking for references to /build in /nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3...
/nix/store/glqw5ylqaygajmsbrm8qs1l3w3dlm648-monetdb-11.29.3
```

From: "nanexcool" <nanexcool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul: 0.8 -> 0.10
Date: Mon, 30 Jul 2018 16:17:30 +0000
Message-ID: <39317.c408921703@nixpkgs.nixlore.dev>
In-Reply-To: <39317@nixpkgs.nixlore.dev>
References: <39317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39317#issuecomment-408921703
X-GitHub-Login: nanexcool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed for me on MacOS:

```
Building pijul (src/main.rs)
....
error: linking with `/nix/store/1raxjnnz5fzjl216r6w9bffprqqxw3jr-clang-wrapper-5.0.2/bin/cc` failed: exit code: 1
...
 = note: ld: library not found for -lcrypto
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
          
error: aborting due to previous error
builder for '/nix/store/xxshgdn9s15bqsbzjcgp0c4r29frwzs8-rust_pijul-0.10.0.drv' failed with exit code 101
error: build of '/nix/store/xxshgdn9s15bqsbzjcgp0c4r29frwzs8-rust_pijul-0.10.0.drv' failed
```

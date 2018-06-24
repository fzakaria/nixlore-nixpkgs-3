From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.10.0 -> 2.11.0
Date: Sun, 24 Jun 2018 04:14:15 +0000
Message-ID: <42482.c399727654@nixpkgs.nixlore.dev>
In-Reply-To: <42482@nixpkgs.nixlore.dev>
References: <42482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42482#issuecomment-399727654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42482&attempt_id=46ae3046-9731-4f2d-a192-3012fa0e7b6c)

Attempted: mbedtls

Partial log (click to expand)
```
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (64 suites, 6720 tests run)
installing
install flags: SHELL=/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\} install
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms4j9xxbv6sh5lw9bw0b9xv8xjhwvk5c-mbedtls-2.11.0/lib  /nix/store/ms4j9xxbv6sh5lw9bw0b9xv8xjhwvk5c-mbedtls-2.11.0/bin
patching script interpreter paths in /nix/store/ms4j9xxbv6sh5lw9bw0b9xv8xjhwvk5c-mbedtls-2.11.0
/nix/store/ms4j9xxbv6sh5lw9bw0b9xv8xjhwvk5c-mbedtls-2.11.0
```

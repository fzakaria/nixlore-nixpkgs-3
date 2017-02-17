From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.15 -> 1.15.1
Date: Fri, 17 Feb 2017 19:59:18 +0000
Message-ID: <22907.c280751330@nixpkgs.nixlore.dev>
In-Reply-To: <22907@nixpkgs.nixlore.dev>
References: <22907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22907#issuecomment-280751330
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test unrestricted2 ... ok
test with_filename ... ok
test with_heading ... ok
test word ... ok
test with_heading_default ... ok

failures:

---- regression_210 stdout ----
	thread 'regression_210' panicked at '/tmp/nix-build-ripgrep-0.4.0.drv-0/ripgrep-0.4.0-src/target/debug/deps/ripgrep-tests/regression_210/72/foo�bar: Error { repr: Os { code: 84, message: "Invalid or incomplete multibyte or wide character" } }', tests/workdir.rs:261
note: Run with `RUST_BACKTRACE=1` for a backtrace.


failures:
    regression_210

test result: FAILED. 105 passed; 1 failed; 0 ignored; 0 measured

error: test failed
builder for ‘/nix/store/znqd0qdndm29nsl2j7h8v5mcjnzw687j-ripgrep-0.4.0.drv’ failed with exit code 101
```

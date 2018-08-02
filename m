From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: 1.10.8 -> 1.11.8; parity-beta: init at 2.0.1
Date: Thu, 02 Aug 2018 19:45:32 +0000
Message-ID: <44170.c410045732@nixpkgs.nixlore.dev>
In-Reply-To: <44170@nixpkgs.nixlore.dev>
References: <44170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44170#issuecomment-410045732
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parity-beta fails on aarch64, but it could be a temporary error:
```
thread '<unnamed>' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 11, kind: WouldBlock, message: "Resource temporarily unavailable" }', libcore/result.rs:945:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.
error: Error during translation/LLVM phase.
```

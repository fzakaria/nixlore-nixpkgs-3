From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-lang: 3.4.0 -> 4.5.0
Date: Sat, 02 Jan 2027 00:45:05 +0000
Message-ID: <588521.c8294988037@nixpkgs.nixlore.dev>
In-Reply-To: <588521@nixpkgs.nixlore.dev>
References: <588521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588521#issuecomment-8294988037
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588521`
Commit: `b55625c400262a95f74b25e80b90da4fa817fe15`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- leo-lang

---

leo-lang
<pre>   Compiling gix-config-value v0.21.2
   Compiling async-trait v0.1.92
   Compiling zlib-rs v0.6.9
   Compiling reqwest v0.13.5
   Compiling unicode-width v0.2.3
   Compiling syn v1.0.109
   Compiling gimli v0.34.0
   Compiling snarkvm-algorithms v5.0.0
   Compiling librocksdb-sys v0.19.0+11.8.1
   Compiling gix-traverse v0.65.0
error: failed to run custom build command for `librocksdb-sys v0.19.0+11.8.1`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-45099-3970066056/source/target/release/build/librocksdb-sys/0b205a6012e997f4/out/build_script_build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (4186440) panicked at /nix/var/nix/builds/nix-45099-3970066056/leo-lang-4.5.0-vendor/source-registry-0/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

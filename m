From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mago: 1.66.3 -> 1.74.1
Date: Fri, 01 Jan 2027 11:44:06 +0000
Message-ID: <610103.c8280235687@nixpkgs.nixlore.dev>
In-Reply-To: <610103@nixpkgs.nixlore.dev>
References: <610103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610103#issuecomment-8280235687
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101114406.q1BCsPKNLZJqBZEmcR_ZZv4hLEkcFVnFP2M3JO6dCuM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610103`
Commit: `7a606b2425d893dd5294eaf006e0ec477967fe2a`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- mago

---

mago
<pre>Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-92889-273796763/source/target/release/build/tikv-jemalloc-sys/cd7ec0e7b87322ca/out/build_script_build` (exit status: 101)
  --- stdout
  TARGET=aarch64-apple-darwin
  HOST=aarch64-apple-darwin
  NUM_JOBS=2
  OUT_DIR=&quot;/nix/var/nix/builds/nix-92889-273796763/source/target/aarch64-apple-darwin/release/build/tikv-jemalloc-sys/5be274711c8988f4/out&quot;
  BUILD_DIR=&quot;/nix/var/nix/builds/nix-92889-273796763/source/target/aarch64-apple-darwin/release/build/tikv-jemalloc-sys/5be274711c8988f4/out/build&quot;
  SRC_DIR=&quot;/nix/var/nix/builds/nix-92889-273796763/mago-1.74.1-vendor/source-registry-0/tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8&quot;
  cargo:rustc-cfg=prefixed
  cargo:rerun-if-env-changed=AARCH64_APPLE_DARWIN_JEMALLOC_OVERRIDE
  cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
  jemalloc override set

  --- stderr

  thread &#x27;main&#x27; (15621509) panicked at /nix/var/nix/builds/nix-92889-273796763/mago-1.74.1-vendor/source-registry-0/tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8/build.rs:135:9:
  Path to `jemalloc` in `JEMALLOC_OVERRIDE=nixpkgs.PTd4/use/system/library/lib/libjemalloc` does not exist
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.7 -> 1.1.0
Date: Mon, 21 Dec 2026 17:23:58 +0000
Message-ID: <605620.c7920597494@nixpkgs.nixlore.dev>
In-Reply-To: <605620@nixpkgs.nixlore.dev>
References: <605620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605620#issuecomment-7920597494
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605620 --additional-package rustfs.tests`
Commit: `381abc91c140e8515a10e940cc88dcf240f8a9e9`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- rustfs
- rustfs.tests.rustfs

---

rustfs
<pre>   Compiling universal-hash v0.6.1
   Compiling crc-catalog v2.5.0
   Compiling crc v3.4.0
   Compiling rustfs-s3-ops v1.1.0 (/build/source/crates/s3-ops)
   Compiling tracing-serde v0.2.0
   Compiling sharded-slab v0.1.7
   Compiling rustfs-gateway-types v0.51.0+aws.2026-12-10 (https://github.com/rustfs/gateway.git?rev=616a8851ea30452e300dc811f8377c5f2b4cddfd#616a8851)
   Compiling matchers v0.2.0
   Compiling tracing-log v0.2.0
   Compiling bigdecimal v0.4.11
   Compiling jiff v1.1.1
   Compiling thread_local v1.1.10
error: couldn&#x27;t find file `/build/rustfs-1.1.0-vendor/source-git-1/rustfs-gateway-types-0.51.0+aws.2026-12-10/src/scalar/../../../../generated/error_status.rs`
   --&gt; /build/rustfs-1.1.0-vendor/source-git-1/rustfs-gateway-types-0.51.0+aws.2026-12-10/src/scalar/error_code.rs:188:1
    |
188 | include!(&quot;../../../../generated/error_status.rs&quot;);
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `rustfs-gateway-types` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

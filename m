From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Wed, 30 Dec 2026 19:25:35 +0000
Message-ID: <571493.c8232114205@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#issuecomment-8232114205
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571493 --package-regex openssl_.*`
Commit: `41996c0b58230ce5d04a9809bc7ae142f70933a6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- openssl_4_1

  ✅ 3 packages built:

- openssl_3_5
- openssl_3_5_fips
- openssl_4_1_fips

---

openssl_4_1
<pre>    ok 105 - kur certout overwriting oldcert
ok 5 - CMP app CLI Mock enrollment
[19:19:56] 80-test_cmp_http.t ....................... 5/6
ok 6 - Mock server has terminated

[19:19:56] 80-test_cmp_http.t ....................... ok   134777 ms (10.17 usr  0.75 sys + 257.41 cusr 57.60 csys = 325.93 CPU)
[19:20:14]

Test Summary Report
-------------------
70-test_quic_multistream.t             (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=404, Tests=3638, 275 wallclock secs (20.71 usr  1.92 sys + 563.54 cusr 112.04 csys = 698.21 CPU)
Result: FAIL
make[2]: *** [Makefile:5340: run_tests] Error 1
make[2]: Leaving directory &#x27;/build/openssl-4.1.1&#x27;
make[1]: *** [Makefile:5337: _tests] Error 2
make[1]: Leaving directory &#x27;/build/openssl-4.1.1&#x27;
make: *** [Makefile:5335: tests] Error 2</pre>

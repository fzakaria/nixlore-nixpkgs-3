From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: 0.42.0 -> 0.45.0; includes fixes to reduce package build time
Date: Sun, 06 Dec 2026 00:20:41 +0000
Message-ID: <595386.c7448285865@nixpkgs.nixlore.dev>
In-Reply-To: <595386@nixpkgs.nixlore.dev>
References: <595386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595386#issuecomment-7448285865
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206002041.S99ZD4HDbtVJ20tePKZOfS6AehFKyUdhIIwPFkOauYA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595386`
Commit: `c58ad15919a995d22058b460bc5379467e0f6e59`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- rcp

---

rcp
<pre>test version::tests::test_display ... ok
test version::tests::test_exact_version_compatibility ... ok
test version::tests::test_json_deserialization_without_git ... ok
test version::tests::test_json_serialization ... ok
test version::tests::wire_revision_mismatch_is_incompatible_in_both_directions ... ok

failures:

---- tests::a_requested_receive_buffer_does_not_narrow_the_window_scale stdout ----

thread &#x27;tests::a_requested_receive_buffer_does_not_narrow_the_window_scale&#x27; (26771) panicked at remote/src/lib.rs:10328:13:
the connection can only ever advertise 65535 bytes, an untouched one 67107840

failures:
    tests::a_requested_receive_buffer_does_not_narrow_the_window_scale

test result: FAILED. 308 passed; 1 failed; 21 ignored; 0 measured; 0 filtered out; finished in 3.32s

error: test failed, to rerun pass `-p rcp-tools-remote --lib`</pre>

From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.7.2 -> 3.1.2; python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 18:49:54 +0000
Message-ID: <607278.c8073859357@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278#issuecomment-8073859357
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607278`
Commit: `6b33b1080141e721fc0884b315c06f1c62a3c512`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- python315Packages.wgpu

  ✅ 2 packages built:

- python314Packages.rendercanvas
- python314Packages.wgpu

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.rendercanvas

  ✅ 1 package built:

- python314Packages.wgpu

---

python314Packages.rendercanvas
<pre>        print(adapter_summary)
&gt;       assert is_lavapipe
E       assert False

examples/tests/test_examples.py:90: AssertionError
----------------------------- Captured stdout call -----------------------------
Apple M2 (IntegratedGPU) via Metal
=============================== warnings summary ===============================
tests/test_backend_asyncio.py::test_backend_asyncio[backend_loop_deletion2]
tests/test_backend_raw.py::test_backend_raw[backend_loop_deletion2]
tests/test_backend_trio.py::test_backend_trio[backend_loop_deletion2]
  /nix/var/nix/b/0w5chsr88ydzzilxzwmwpl4m2w/source/tests/testutils_backends.py:45: RuntimeWarning: coroutine &#x27;backend_loop_deletion2.&lt;locals&gt;.foo&#x27; was never awaited
    gc.collect()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED examples/tests/test_examples.py::test_that_we_are_on_lavapipe - assert False
===== 1 failed, 202 passed, 4 skipped, 2 deselected, 3 warnings in 43.67s ======</pre>

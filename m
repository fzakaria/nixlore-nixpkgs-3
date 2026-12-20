From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.40.22 -> 0.40.25
Date: Sun, 20 Dec 2026 14:13:13 +0000
Message-ID: <604822.c7888219163@nixpkgs.nixlore.dev>
In-Reply-To: <604822@nixpkgs.nixlore.dev>
References: <604822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604822#issuecomment-7888219163
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604822`
Commit: `9b50f132eabb6c7371e590a03490e66a837e833f`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- alpaca
- ollama-vulkan

  ✅ 4 packages built:

- chatd
- ollama (ollama-cpu)
- ollama-cuda
- ollama-rocm

---

ollama-vulkan
<pre>-- Installing: /build/source/build/lib/ollama/LLAMA_CPP_LICENSE
-- Installing: /build/source/build/lib/ollama/CPP_HTTPLIB_LICENSE
-- Installing: /build/source/build/lib/ollama/LLAMA_CPP_VENDORS_LICENSE
-- Installing: /build/source/build/lib/ollama/libggml-cpu-alderlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cannonlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cascadelake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-cooperlake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-haswell.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-icelake.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-ivybridge.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-piledriver.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sandybridge.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sapphirerapids.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-skylakex.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-sse42.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-x64.so
-- Installing: /build/source/build/lib/ollama/libggml-cpu-zen4.so
[ 78%] Completed &#x27;ollama-llama-server-local&#x27;
[ 78%] Built target ollama-llama-server-local
make: *** [Makefile:139: all] Error 2</pre>

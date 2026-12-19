From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino*: 2026.4.0 -> 2026.5.1, onnxruntime: fix OpenVINO 2026.5 tests
Date: Sat, 19 Dec 2026 14:32:12 +0000
Message-ID: <604585.c7868851677@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585#issuecomment-7868851677
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219143212.6GkhG7E_JQnfd-Yky3RshQZN_Ts91Z-794bf2T7Jw60@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604585 --package openvino-tokenizers --package python3Packages.openvino-tokenizers --package python3Packages.openvino-genai --package python3Packages.ai-edge-litert --package openvino --package openvino-genai --package python3Packages.openvino`
Commit: `eb3c37f643aa86e2f565fc988211f505cb16aa6d`

---
### `x86_64-linux`

  ✅ 7 packages built:

- openvino
- openvino-tokenizers
- openvino-genai
- python3Packages.openvino
- python3Packages.openvino-genai
- python3Packages.openvino-tokenizers
- python3Packages.ai-edge-litert

Limited to the packages changed here plus `python3Packages.ai-edge-litert` (links against libopenvino); the remaining reverse dependencies were not built.

AI assistance: run and posted with an AI coding agent (DeepSeek Harness).

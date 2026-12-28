From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.numba-cuda: fix cache compatibility and CUDA IPC serialization
Date: Mon, 28 Dec 2026 16:52:21 +0000
Message-ID: <608576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608576
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NVIDIA/numba-cuda/issues/940

https://github.com/NVIDIA/numba-cuda/pull/941

https://github.com/NVIDIA/numba-cuda/pull/942

https://hydra.nixos-cuda.org/build/1642702

## Things done

- Built on platform:
  - [x] aarch64-linux

```
NUMBA_ENABLE_CUDASIM=1
==== 790 passed, 1145 skipped, 6 xfailed, 1 xpassed, 168 warnings in 45.18s ====
```

Assisted-by: Freehand (OpenAI gpt-6.3-astra)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608576
base-commit: 115ef020f42ed6b8b55ee317ee6f5144700d5aeb

From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cuda-core.gpuCheck: limit mocked fstat failures to the cache file
Date: Mon, 28 Dec 2026 16:26:25 +0000
Message-ID: <608558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608558
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NVIDIA/cuda-python/issues/3903

https://hydra.nixos-cuda.org/build/1642694

```
OSError: fstat refused
67 passed, 170 deselected, 32 warnings in 2.54s
```

## Things done


Assisted-by: Freehand (OpenAI gpt-6.3-astra)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608558
base-commit: 994cba12e066c5f9069758cbaad169bc4b249f28

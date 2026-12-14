From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: fix tests
Date: Mon, 14 Dec 2026 16:18:54 +0000
Message-ID: <602334.c7705807112@nixpkgs.nixlore.dev>
In-Reply-To: <602334@nixpkgs.nixlore.dev>
References: <602334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602334#issuecomment-7705807112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602334 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.torchaudio.gpuCheck --package python313Packages.torchaudio.gpuCheck`
Commit: `56a78ac87561596da3d44689f50dd9b9bb60224f`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.torchaudio.gpuCheck
- python313Packages.torchaudio.gpuCheck

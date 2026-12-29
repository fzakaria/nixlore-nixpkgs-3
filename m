From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numba-cuda: fix cache compatibility and CUDA IPC serialization
Date: Tue, 29 Dec 2026 16:13:00 +0000
Message-ID: <608576.c8191794834@nixpkgs.nixlore.dev>
In-Reply-To: <608576@nixpkgs.nixlore.dev>
References: <608576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608576#issuecomment-8191794834
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608576 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `6f15da0bafb256ce22998e9b0711651e022b1db9`

---
### `x86_64-linux`

  ✅ 1 package built:

- python314Packages.numba-cuda

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: fix gpu tests
Date: Tue, 29 Dec 2026 18:58:19 +0000
Message-ID: <608995.c8196457220@nixpkgs.nixlore.dev>
In-Reply-To: <608995@nixpkgs.nixlore.dev>
References: <608995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608995#issuecomment-8196457220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608995 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.triton.gpuCheck`
Commit: `03ecdf9bd0c0a622b52dc3d9bb6542f64fbce043`

---
### `x86_64-linux`

  ✅ 1 package built:

- python3Packages.triton.gpuCheck

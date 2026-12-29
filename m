From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-core.gpuCheck: limit mocked fstat failures to the cache file
Date: Tue, 29 Dec 2026 15:52:40 +0000
Message-ID: <608558.c8191206395@nixpkgs.nixlore.dev>
In-Reply-To: <608558@nixpkgs.nixlore.dev>
References: <608558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608558#issuecomment-8191206395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608558 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.cuda-core.gpuCheck`
Commit: `c05ad5b60407652f48cf11d19f57c7ca1f8e5f06`

---
### `x86_64-linux`

  ✅ 1 package built:

- python3Packages.cuda-core.gpuCheck

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: skip OOMing tests in gpuCheck
Date: Sat, 02 Jan 2027 10:21:32 +0000
Message-ID: <610486.c8304644985@nixpkgs.nixlore.dev>
In-Reply-To: <610486@nixpkgs.nixlore.dev>
References: <610486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610486#issuecomment-8304644985
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610486 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torchaudio.gpuCheck`
Commit: `c4dd07650bf4ca30886affa5b93bec38086d1b80`

---
### `x86_64-linux`

  ✅ 1 package built:

- python3Packages.torchaudio.gpuCheck

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ollama: fix cuda build
Date: Tue, 29 Dec 2026 13:27:50 +0000
Message-ID: <608899.c8187063698@nixpkgs.nixlore.dev>
In-Reply-To: <608899@nixpkgs.nixlore.dev>
References: <608899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608899#issuecomment-8187063698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608899 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `9fc43e15900d8159cd639909797bb3e0887ffe4a`

---
### `x86_64-linux`

  ✅ 3 packages built:

- ollama (ollama-cuda)
- chatd
- alpaca

From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sun, 20 Dec 2026 16:26:02 +0000
Message-ID: <582335.r6431251413@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#pullrequestreview-6431251413
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixed #604362 for me

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582335`
Commit: `6b5fd6ff07e821284a15d474aba88f3964f48ddc`

---
### `x86_64-linux`

  ✅ 1 package built:

- t3code

---
### `aarch64-linux`

  ✅ 1 package built:

- t3code

---
### `aarch64-darwin`

  ✅ 1 package built:

- t3code

NOTE: had to rebase this PR onto `nixos-unstable`, so it wouldn't try to build Chromium from source

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>

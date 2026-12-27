From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin.cuda: fix build
Date: Sun, 27 Dec 2026 20:52:59 +0000
Message-ID: <607327.c8130212462@nixpkgs.nixlore.dev>
In-Reply-To: <607327@nixpkgs.nixlore.dev>
References: <607327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607327#issuecomment-8130212462
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607327 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.tensorflow-bin`
Commit: `985db73b278c18766f29938bc21c74725d749422`

---
### `x86_64-linux`

  ✅ 1 package built:

- python3Packages.tensorflow-bin

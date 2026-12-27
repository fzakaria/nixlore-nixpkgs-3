From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: honor cudaCapabilities in C++ and Python builds
Date: Sun, 27 Dec 2026 18:49:53 +0000
Message-ID: <607378.c8127841927@nixpkgs.nixlore.dev>
In-Reply-To: <607378@nixpkgs.nixlore.dev>
References: <607378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607378#issuecomment-8127841927
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607378 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package dlib --package python3Packages.dlib`
Commit: `3e6c0a913d48907fbb5a6f8635f1584080001a38`

---
### `x86_64-linux`

  ✅ 2 packages built:

- dlib
- python3Packages.dlib

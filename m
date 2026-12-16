From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: fix compilation with NDK r30
Date: Wed, 16 Dec 2026 14:00:57 +0000
Message-ID: <603199.c7773234409@nixpkgs.nixlore.dev>
In-Reply-To: <603199@nixpkgs.nixlore.dev>
References: <603199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603199#issuecomment-7773234409
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216140057.QTzmG-ZryQOCJW726WPBzh3FoqbSml3tzoYiZNOfP2E@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603199 --additional-package pkgsCross.aarch64-android-prebuilt.hello --additional-package pkgsCross.armv7a-android-prebuilt.hello`
Commit: `c91d8c244c8e73bc57cce2cf4d1f2959042a37cf`

---
### `x86_64-linux`

  ✅ 2 packages built:

- pkgsCross.aarch64-android-prebuilt.hello
- pkgsCross.armv7a-android-prebuilt.hello

---

`hello` also builds with androidNdkVersion = "29" and androidSdkVersion = "35".

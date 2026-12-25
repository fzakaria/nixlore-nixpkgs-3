From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenshot: fix cuda build
Date: Fri, 25 Dec 2026 16:33:49 +0000
Message-ID: <607111.c8071217234@nixpkgs.nixlore.dev>
In-Reply-To: <607111@nixpkgs.nixlore.dev>
References: <607111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607111#issuecomment-8071217234
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607111 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package libopenshot`
Commit: `c1db716ea71d89058a159a111b3f4968e096d204`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- libopenshot

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Androidndk standalone toolchain support
Date: Fri, 07 Sep 2018 21:39:51 +0000
Message-ID: <45757.c419572972@nixpkgs.nixlore.dev>
In-Reply-To: <45757@nixpkgs.nixlore.dev>
References: <45757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45757#issuecomment-419572972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45757&attempt_id=767d6057-70be-4997-acba-517a756d8fd3)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsCross.android64.gmp

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.android64.gmp' because:
error: attribute 'android64' in selection path 'pkgsCross.android64.gmp' not found

```

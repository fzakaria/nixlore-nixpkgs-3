From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Androidndk standalone toolchain support
Date: Fri, 07 Sep 2018 21:39:41 +0000
Message-ID: <45757.c419572931@nixpkgs.nixlore.dev>
In-Reply-To: <45757@nixpkgs.nixlore.dev>
References: <45757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45757#issuecomment-419572931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45757&attempt_id=cbdb6327-959c-4313-b214-338ad395015f)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsCross.androidndk.android64.gmp

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.androidndk.android64.gmp' because:
error: attribute 'androidndk' in selection path 'pkgsCross.androidndk.android64.gmp' not found

```

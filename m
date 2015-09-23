From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-dom bump
Date: Wed, 23 Sep 2015 10:00:00 +0000
Message-ID: <10012.c142550333@nixpkgs.nixlore.dev>
In-Reply-To: <10012@nixpkgs.nixlore.dev>
References: <10012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10012#issuecomment-142550333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch does not apply cleanly on top of https://github.com/NixOS/nixpkgs/pull/10011:

```
$ curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/10012.patch | git am
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3481    0  3481    0     0   6820      0 --:--:-- --:--:-- --:--:--  6812
Applying: bump ghcjs, ghcjs-boot, ghcjs-shims
error: patch failed: pkgs/development/compilers/ghcjs/default.nix:29
error: pkgs/development/compilers/ghcjs/default.nix: patch does not apply
Patch failed at 0001 bump ghcjs, ghcjs-boot, ghcjs-shims
The copy of the patch that failed is found in:
   /home/simons/.nix-defexpr/.git/rebase-apply/patch
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
```

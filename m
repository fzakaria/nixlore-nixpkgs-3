From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 09:51:21 +0000
Message-ID: <4065.c58634879@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-58634879
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch doesn't look like it's based on the current `master`. Github says that it modifies 294(!) files, which cannot be right. Also, the patch doesn't apply to the current master branch:

```
$ curl https://github.com/NixOS/nixpkgs/pull/4065.patch | git am
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  705k    0  705k    0     0   319k      0 --:--:--  0:00:02 --:--:--  319k
Applying: Upgrade Haskell GHC wrapping.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:369: trailing whitespace.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:381: trailing whitespace.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:391: trailing whitespace.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:551: trailing whitespace.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:554: trailing whitespace.
error: pkgs/development/libraries/haskell/ghc-mod/4.1.6.nix: does not exist in index
error: pkgs/development/libraries/haskell/ghc-mod/5.0.1.2.nix: does not exist in index
Patch failed at 0001 Upgrade Haskell GHC wrapping.
```

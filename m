From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add more hsc3 related packages
Date: Mon, 27 Oct 2014 21:46:07 +0000
Message-ID: <4691.c60675144@nixpkgs.nixlore.dev>
In-Reply-To: <4691@nixpkgs.nixlore.dev>
References: <4691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4691#issuecomment-60675144
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot apply this patch to `master`:

```
$ curl https://github.com/NixOS/nixpkgs/pull/4691.patch | git am
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 17675    0 17675    0     0  27925      0 --:--:-- --:--:-- --:--:-- 27966
Applying: Add hsc3 haskell package.
/home/simons/.nix-defexpr/.git/rebase-apply/patch:28: trailing whitespace.
  }; 
error: pkgs/applications/editors/emacs-modes/hsc3/default.nix: already exists in index
error: pkgs/development/libraries/haskell/hsc3/default.nix: already exists in index
error: patch failed: pkgs/top-level/all-packages.nix:9080
error: pkgs/top-level/all-packages.nix: patch does not apply
error: patch failed: pkgs/top-level/haskell-packages.nix:1270
error: pkgs/top-level/haskell-packages.nix: patch does not apply
Patch failed at 0001 Add hsc3 haskell package.
```

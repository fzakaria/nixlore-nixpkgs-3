From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxtablet: git-2013-10-21 -> 1.4
Date: Tue, 19 Jul 2016 01:53:25 +0000
Message-ID: <17085.c233509537@nixpkgs.nixlore.dev>
In-Reply-To: <17085@nixpkgs.nixlore.dev>
References: <17085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17085#issuecomment-233509537
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM I was able to compile them. The caveat though is I'm not actually able to test it, since ... well, I don't have a tablet.

---

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, 1 unresolved discussion, some commit checks failed.

---

_[pkgs/os-specific/linux/gfxtablet/default.nix, line 10 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17085#-KN-qdme0c5KGYXkgkBp:-KN-qdmfGBNTlm9hDwEb:-1485718697) ([raw file](https://github.com/nixos/nixpkgs/blob/50b690fd03dabb5c3e21c31e59ab2187d4b5f8a7/pkgs/os-specific/linux/gfxtablet/default.nix#L10)):_

> ``` Nix
>     sha256 = "14ll9rls2mamllmpwjiv2dc6165plazv7ny9cliylafrwgb55l7p";
>     url = "https://github.com/rfc2822/GfxTablet.git";
>   };
> ```
What was generating this information? Should we have kept it around?

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17085#-:-KN-qlB0oCZm1uEmtJDl:332723372)_

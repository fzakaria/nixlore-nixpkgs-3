From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix on darwin (fixes #15768)
Date: Thu, 25 Aug 2016 12:36:50 +0000
Message-ID: <17962.c242370739@nixpkgs.nixlore.dev>
In-Reply-To: <17962@nixpkgs.nixlore.dev>
References: <17962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17962#issuecomment-242370739
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building on linux and darwin now.

---

Reviewed 1 of 2 files at r1.
Review status: 1 of 2 files reviewed at latest revision, 1 unresolved discussion, some commit checks broke.

---

_[pkgs/applications/graphics/inkscape/default.nix, line 21 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17962#-KQ0fAghgDuoXcVfq_DE:-KQ0fAghgDuoXcVfq_DF:bchp29x) ([raw file](https://github.com/nixos/nixpkgs/blob/51a008c9ae7627cf558bdbc497eacf83a5f39eaf/pkgs/applications/graphics/inkscape/default.nix#L21)):_

> ``` Nix
>   sha256 = "1j45hc7s5n9m7pam638mwwrpdsfs87bxkaa2kkmki3jrhkgv05ca";
> };
> ```
Can this patch be fetched with `fetchpatch` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpatch/default.nix, https://github.com/NixOS/nixpkgs/blob/master/doc/coding-conventions.xml#L663-L679) and included in the standard patches list?

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17962#-:-KQ0fZ1kshDJNK0-VDhE:b-kj2ran)_

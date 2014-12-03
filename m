From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 03 Dec 2014 18:09:30 +0000
Message-ID: <3661.c65457966@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-65457966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) I actually suggested such a thing a week ago https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-64666947 (not knowing you were doing it). Half of the occurrences will still only work with `gcc`, but I see no clearly better way for now. _(We could define both `gcc` and `cc` if it was gcc underneath, and migrate only those occurrences that really counted on both compilers, but I don't see much difference.)_

So the plan is not a "standard merge", but exporting nicer patches from the diff and applying them to the official repo?

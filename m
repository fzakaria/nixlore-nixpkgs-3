From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: apply patch to fix build on armv6l
Date: Wed, 06 Nov 2019 03:21:49 +0000
Message-ID: <72819.c550124881@nixpkgs.nixlore.dev>
In-Reply-To: <72819@nixpkgs.nixlore.dev>
References: <72819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72819#issuecomment-550124881
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 My original patch had a special case in the sed expression for armv6 (ie. `armv[67].*`), but I later updated it at @kirelagin's suggestion to just be `armv.*` since there was no real reason to restrict it to certain ARM versions.

I submitted the new version upstream as well, see: https://sourceforge.net/p/gnu-efi/patches/71/

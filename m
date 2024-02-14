From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fcitx sogou pinyin
Date: Wed, 14 Feb 2024 21:04:23 +0000
Message-ID: <53085.c1944587358@nixpkgs.nixlore.dev>
In-Reply-To: <53085@nixpkgs.nixlore.dev>
References: <53085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53085#issuecomment-1944587358
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just tried updating [my earlier branch](https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:sogou) on this.
the [arch package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=fcitx-sogoupinyin)'s `curl 'https://shurufa.sogou.com/linux' | grep -o ".deb"` (paraphrasing) isn't directly yielding results for me, tho browsing the sogou web page i am finding a .deb button.
unfortunately, the .deb yields me a HTTP 403 (outside of china).
this i guess begs the question... how do we proceed from here?

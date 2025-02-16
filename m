From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fcitx sogou pinyin
Date: Sun, 16 Feb 2025 12:23:59 +0000
Message-ID: <53085.c2661408030@nixpkgs.nixlore.dev>
In-Reply-To: <53085@nixpkgs.nixlore.dev>
References: <53085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53085#issuecomment-2661408030
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly we shouldn't have any IMEs in Nixpkgs that still uses Fcitx *4*. Heck, we don't even support Fcitx 4 for the input method module anymore since https://github.com/NixOS/nixpkgs/commit/051b74fe7d7398c24fee4d703bd1e32a88b68393, and Fcitx 4 itself hasn't been available in Nixpkgs since 23.05...

I'm of the disposition to close this issue entirely. If Sogou ever switches to Fcitx 5 then it's a different story, but I sincerely doubt this will ever happen, judging by the fact it only claims to support Ubuntu **20.04** on its website. It's a classic case of Chinese proprietary software pretending to support the Linux userbase, doing the bare minimum to make it work, and not really giving much of a fuck about it afterwards.

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Wed, 04 Jun 2025 10:35:10 +0000
Message-ID: <24137.c2939502001@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-2939502001
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I found this a bit late, but is this the same reason why I had to patch ST with https://st.suckless.org/patches/themed_cursor/ (adds `libXcursor` dependency) and roughly [port it to DWM](https://git.sr.ht/~acidbong/dwm/commit/67acf3fc29cfc1bf4f70e7401a1fc581474e6b42) as well?

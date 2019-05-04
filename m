From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packagages needlessly conflicts with ghc
Date: Sat, 04 May 2019 14:20:58 +0000
Message-ID: <60914.c489331266@nixpkgs.nixlore.dev>
In-Reply-To: <60914@nixpkgs.nixlore.dev>
References: <60914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60914#issuecomment-489331266
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg Yes, ghc should be a runtime dependency of xmonad, since configuration is done by recompiling the application. But no, ghc is not made available by xmonad-with-packages, just the man-page. :P

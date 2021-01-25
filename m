From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Mon, 25 Jan 2021 13:45:55 +0000
Message-ID: <86601.c766826671@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-766826671
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would have to set proper font family/language. But it looks like they already implemented it in https://chromium.googlesource.com/chromium/src.git/+/671511b00e2d6c374a3079c1c379d2d0dfad32fe (via https://wiki.archlinux.org/index.php/fonts#Emoji_and_symbols) so I would expect Chromium to just work.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: fix wrapGAppsHook usage
Date: Mon, 13 Apr 2020 21:42:46 +0000
Message-ID: <84981.c613112303@nixpkgs.nixlore.dev>
In-Reply-To: <84981@nixpkgs.nixlore.dev>
References: <84981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84981#issuecomment-613112303
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please review and test, I have very little idea of whether the change is correct.
> 
> However, I tried that applying the first commit breaks riot-desktop (opening a native file dialog will crash) and applying the second commit fixes it again.
> 
> @worldofpeace is that what you mean by "It needs to be rewritten in whatever fashion that the `makeWrapper` call happens in `postFixup`." in #84913?

Yep, you've done this correctly.

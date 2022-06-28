From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim uses "Session: xterm" instead of "Session: none + xmonad"
Date: Tue, 28 Jun 2022 19:30:41 +0000
Message-ID: <4300.c1169145483@nixpkgs.nixlore.dev>
In-Reply-To: <4300@nixpkgs.nixlore.dev>
References: <4300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4300#issuecomment-1169145483
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` services.xserver.desktopManager.xterm.enable = false;``` doesn't work for me at all

I end up getting 3 xterm windows when running startx

From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Wed, 11 Sep 2019 15:41:35 +0000
Message-ID: <68498.c530439527@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-530439527
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Haskell [`dbus`](http://hackage.haskell.org/package/dbus) package is also affected by this. That may explain why `taffybar` is broken.

Interestingly there was a patch to fix it included in `nixpkgs`: https://github.com/NixOS/nixpkgs/commit/dd8f60fbd94c09ae6bbc4553079cd199a1635dfc

But has since been removed: https://github.com/NixOS/nixpkgs/commit/87ec7bb087b7d475c9118dcfff8b35ef62f8ce1a

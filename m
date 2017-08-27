From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Sun, 27 Aug 2017 15:51:10 +0000
Message-ID: <27982.c325206718@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-325206718
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's going to take quite a long time to be fixed. We really need a workaround here. I tried building a patched version of xmonad using @dudebout 's proposed patch upstream (https://github.com/dudebout/xmonad/tree/patch-1) but it is not enough since `cabal2nix` will also need patching. Any idea for the short term?

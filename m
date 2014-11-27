From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Thu, 27 Nov 2014 13:18:47 +0000
Message-ID: <5025.c64789324@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-64789324
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `xmonad` from `~/.xsession`. That setup doesn't require the whole `$XMONAD_GHC` business, so I don't feel qualified to have an opinion on how this issue should be solved. If others feel that a wrapper is the way to go, then that's fine with me.

It might be nice to have that wrapper available in Nixpkgs, though, not in NixOS.

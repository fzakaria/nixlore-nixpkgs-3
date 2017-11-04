From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Sat, 04 Nov 2017 19:03:06 +0000
Message-ID: <30517.c341921852@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-341921852
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I do to add XMonad to any config of mine:
https://github.com/NeQuissimus/DevSetup/blob/master/nixos-xmonad.nix#L42

I am already defining that I want to enable xmonad. Why should I have to add it again to "default"?

From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybinder-3.0: Add package
Date: Tue, 29 Apr 2014 05:39:06 +0000
Message-ID: <2417.c41643182@nixpkgs.nixlore.dev>
In-Reply-To: <2417@nixpkgs.nixlore.dev>
References: <2417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2417#issuecomment-41643182
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @iElectric 

The two packages (`keybinder` vs `keybinder-3.0`) expose different pkgconfig names, so names, and the contents of the headers are different ([this](https://github.com/engla/keybinder/blob/master/libkeybinder/keybinder.h) vs [that](https://github.com/engla/keybinder/blob/keybinder-3.0/libkeybinder/keybinder.h)); the differences are deeper than just `gtk2` vs `gtk3`. Both are on their own branches, and, as I understand it, only coincidentally share the same current version number.

So, my understanding is that, much like GTK (i.e. the `gtk2` and `gtk3` packages/nix-exprs), `keybinder` and `keybinder-3.0` should be two different packages.

Thoughts?

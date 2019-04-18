From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: Add mutter keybindings (backport to release-19.03)
Date: Thu, 18 Apr 2019 02:30:26 +0000
Message-ID: <59805.c484332308@nixpkgs.nixlore.dev>
In-Reply-To: <59805@nixpkgs.nixlore.dev>
References: <59805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59805#issuecomment-484332308
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've backported your change from #59765, @jtojnar. Only merge conflict was in the function arguments and trivial to resolve manually.

The change seems to work on 19.03: gnome-control-center launched from the `results` folder produced in some temporary location by `nix-review wip --branch release-19.03` does indeed show quite a lot more entries in the keybindings list.

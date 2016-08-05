From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-3: remove ibus from corePackages
Date: Fri, 05 Aug 2016 20:32:04 +0000
Message-ID: <17532.c237956139@nixpkgs.nixlore.dev>
In-Reply-To: <17532@nixpkgs.nixlore.dev>
References: <17532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17532#issuecomment-237956139
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the ibus module also be enabled by default with GNOME (i.e., `i18n.inputMethod.enabled = "ibus";` added to `nixos/modules/services/x11/desktop-managers/gnome3.nix`)? I think that was the intent in putting `pkgs.ibus` in corePackages, and I also think GNOME requires IBus to work with Wayland.

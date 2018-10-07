From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 07 Oct 2018 09:07:08 +0000
Message-ID: <5071.c427637552@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-427637552
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does not work for you? It runs just fine on my Thinkpad. Relevant packages:
alacritty    # terminal
firefox-unwrapped    # needs xwayland
way-cooler    # tiling window manager
wayland    # wayland
xwayland    # needed for firefox
zathura    # pdf viewer

I'm still looking for an image viwer.  I used https://github.com/eXeC64/imv but that did not compile for quite some time. I see version 3.0.0 is released while nixos is still on 2.1.3: https://nixos.org/nixos/packages.html#imv

I'll try to upgrade imv.

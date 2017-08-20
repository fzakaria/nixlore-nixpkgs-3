From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing kdesu
Date: Sun, 20 Aug 2017 22:02:02 +0000
Message-ID: <28426.c323614870@nixpkgs.nixlore.dev>
In-Reply-To: <28426@nixpkgs.nixlore.dev>
References: <28426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28426#issuecomment-323614870
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/blob/ae02dd2d0a272142b97a007936a88922422bacb3/nixos/modules/services/x11/desktop-managers/plasma5.nix#L71
the kdesu package should be installed already (@razvan-panda said on IRC that their config enables plasma5)

Building kdesu locally (but not installing plasma5) doesn't produce a kdesu binary for some reason

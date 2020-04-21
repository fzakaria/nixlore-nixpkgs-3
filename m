From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Tue, 21 Apr 2020 19:35:32 +0000
Message-ID: <85707.c617370461@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617370461
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got so many root channels so that I can import packages from different channels in configuration.nix (see the line with `bluez` or `linuxPackages_latest`). The "main" `nixos` channel is `nixos-20.03`.

I'll try overriding the version of libinput soon.

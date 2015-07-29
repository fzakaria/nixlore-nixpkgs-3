From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: qtile as desktopManager
Date: Wed, 29 Jul 2015 10:21:57 +0000
Message-ID: <9034.c125912693@nixpkgs.nixlore.dev>
In-Reply-To: <9034@nixpkgs.nixlore.dev>
References: <9034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9034#issuecomment-125912693
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get:

```
$ nix-instantiate --dry-run nixos/ -A system
error: attribute ‘qtile’ missing, at /home/eelco/Dev/nixpkgs/nixos/modules/services/x11/desktop-managers/qtile.nix:6:9
```

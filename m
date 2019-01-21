From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: split into common, flashback and 3
Date: Mon, 21 Jan 2019 19:25:21 +0000
Message-ID: <54415.c456177134@nixpkgs.nixlore.dev>
In-Reply-To: <54415@nixpkgs.nixlore.dev>
References: <54415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54415#issuecomment-456177134
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to share some of this with elementary?

I'm sure we could work it to be this way, and in the end they have very similar configuration.
Though they don't use a lot of gnome's dbus services.

I've also noticed a usecase where people would like to use less of gnome's [dbus services](https://gitlab.com/yegortimoshenko/nixos-systems/blob/master/overlay/modules/services/gnome3.nix) in general.

> Also I am thinking about making the `sessionPath` option internal.

Don't people need that to use extra shell extensions in nixpkgs?

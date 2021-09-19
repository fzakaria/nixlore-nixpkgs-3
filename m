From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppCenter for Pantheon desktop with our Flatpak backend
Date: Sun, 19 Sep 2021 13:56:59 +0000
Message-ID: <70214.c922478179@nixpkgs.nixlore.dev>
In-Reply-To: <70214@nixpkgs.nixlore.dev>
References: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214#issuecomment-922478179
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am also thinking of whether we should make appcenter installed by default.

We should do that only when it's usable. So we would have to enable flatpak too, but i think most nixos users wouldn't want that by default. It also should add the elementary repo automatically.

I would like to have appcenter installed by default when it supports nix packages via packagekit.

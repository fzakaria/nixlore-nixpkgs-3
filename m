From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add dbus dependencies for gnome3 pinentry
Date: Thu, 31 Oct 2019 23:41:05 +0000
Message-ID: <72391.c548611163@nixpkgs.nixlore.dev>
In-Reply-To: <72391@nixpkgs.nixlore.dev>
References: <72391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72391#issuecomment-548611163
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking `gnome-keyring` and `services.gnome3.core-os-services`. Basically wherever something depended on `gcr` somehow pulling this in.

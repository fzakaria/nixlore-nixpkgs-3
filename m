From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software crash
Date: Wed, 09 May 2018 21:38:11 +0000
Message-ID: <40253.c387883524@nixpkgs.nixlore.dev>
In-Reply-To: <40253@nixpkgs.nixlore.dev>
References: <40253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40253#issuecomment-387883524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed as a part of https://github.com/NixOS/nixpkgs/commit/03e83a08933b76dbe742c91750ee5b1f759ecda0, needs partial backport.

GNOME Shell is primarily used for installing Shell extensions, optionally it can update some firmwares when fwupd is enabled. In the future, we should get [Nix backend](https://github.com/NixOS/nixpkgs/issues/21230) and also [Flatpak](https://github.com/NixOS/nixpkgs/pull/33371) support.

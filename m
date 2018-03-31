From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Sat, 31 Mar 2018 03:07:23 +0000
Message-ID: <30582.c377661349@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-377661349
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ryantm/nixpkgs-update only updates things that are in nixpkgs! First get it in, then I'll try to keep it up to date.

In case you were looking for guidance to how to structure the nix expr to get it to auto update, I think my scripts would not be able to update this as is. If you put the version and src derivation into the default.nix file, I think it would figure it out. Oh, also my scripts don't know how to update things that start failing to build, they only update things where the version number changes currently.

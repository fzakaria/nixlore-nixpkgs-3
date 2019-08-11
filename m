From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ofborg eval
Date: Sun, 11 Aug 2019 22:44:58 +0000
Message-ID: <66495.c520267336@nixpkgs.nixlore.dev>
In-Reply-To: <66495@nixpkgs.nixlore.dev>
References: <66495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66495#issuecomment-520267336
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately ofborg will always fail the PR because master fails. I've intended on fixing this :/

Ah I see, though it did seem to progress.

---

The next eval failure is unrelated to this in 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/syncthing-gtk/default.nix

Because of the `gdk-pixbuf` rename.

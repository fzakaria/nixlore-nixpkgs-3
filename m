From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gedit, libmediaart, fix xdg-user-dirs, enable GI in grilo, prioritize nautilus mimetype, seahorse, gnome-music, glade, gnome-documents
Date: Sat, 19 Apr 2014 09:55:02 +0000
Message-ID: <2315.c40865627@nixpkgs.nixlore.dev>
In-Reply-To: <2315@nixpkgs.nixlore.dev>
References: <2315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2315#issuecomment-40865627
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get collision between `/nix/store/65wds432g6bi5c6kmxb5m0b2l35nj4gb-file-roller-3.10.2.1/share/icons/hicolor/icon-theme.cache' and`/nix/store/0f9mdqshk3zak4rigp4309wsszqvihc1-transmission-remote-gtk-1.1.1/share/icons/hicolor/icon-theme.cache'; use `nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages

we need remove icon-theme.cache from both packages, i'll make it gets removed from transmission-remote-gtk

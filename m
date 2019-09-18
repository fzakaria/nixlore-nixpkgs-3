From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Wed, 18 Sep 2019 02:52:19 +0000
Message-ID: <68608.c532496286@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-532496286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened MRs upstream for the undeclared gio-unix-2.0 
- [x]  https://gitlab.gnome.org/GNOME/gnome-builder/merge_requests/215
- [x]  https://gitlab.gnome.org/GNOME/gnome-user-share/merge_requests/15

^ all looked accidental.

Haven't MR'd for gnome-terminal yet. Rather interesting for that one, there wasn't that problem before IIRC.

**Edit**: perhaps because vte doesn't have `gio-unix-2.0` in `Requires` anymore
* https://gitlab.gnome.org/GNOME/vte/issues/81#note_602956 

Opened 
- [x] https://gitlab.gnome.org/GNOME/gnome-terminal/issues/165

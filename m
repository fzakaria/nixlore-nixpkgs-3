From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybinding/keyboard issues under GNOME
Date: Fri, 06 Dec 2019 23:34:28 +0000
Message-ID: <75110.c562782327@nixpkgs.nixlore.dev>
In-Reply-To: <75110@nixpkgs.nixlore.dev>
References: <75110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75110#issuecomment-562782327
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wouldn't have guessed it would happen when just locking when dealing with just native bindings, but not quite sure.

Extensions will do a disable/enable loop on lock/unlock, so if you're running dash-to-dock, which also binds `Super-N` that could be it. (Not sure why the `switch-application` actions doesn't show up in gnome-control-center, and therefor doesn't offer to replace, though the schemas are available so that's probably not us either).

 Gnome-shell's issue tracker https://gitlab.gnome.org/GNOME/gnome-shell/issues/

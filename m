From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybinding/keyboard issues under GNOME
Date: Sun, 08 Dec 2019 01:10:09 +0000
Message-ID: <75110.c562902127@nixpkgs.nixlore.dev>
In-Reply-To: <75110@nixpkgs.nixlore.dev>
References: <75110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75110#issuecomment-562902127
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to be of help, I've run into the same issues when making a gnome-shell extension :) For completeness I found an existing issue for this here: https://gitlab.gnome.org/GNOME/gnome-shell/issues/1093. 3.32 added these default shortcuts so I'm guessing you started seeing this after upgrading from 3.30.

Now gnome-control-center will still happily bind `Super-N` without notifying the user about the conflict, so that's probably a bug with gnome-shell/gnome-control-center. I filed a bug for this upstream: https://gitlab.gnome.org/GNOME/gnome-shell/issues/2006

For other nice extensions there's [switcher](https://github.com/daniellandau/switcher), which lets you search for widows/applications, and if you like tiling I can plug my own extension [paperwm](https://github.com/paperwm/PaperWM/) :p.

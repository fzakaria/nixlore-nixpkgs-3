From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection broken on darwin
Date: Thu, 03 Oct 2019 04:06:12 +0000
Message-ID: <70300.c537775949@nixpkgs.nixlore.dev>
In-Reply-To: <70300@nixpkgs.nixlore.dev>
References: <70300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70300#issuecomment-537775949
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this upstream issue: [glib 2.62.0 breaks loading dylibs as modules](https://gitlab.gnome.org/GNOME/glib/issues/1887). It's fixed on master so we should probably pick the patches.

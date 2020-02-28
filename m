From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.glade: 3.22.1 -> 3.22.2
Date: Fri, 28 Feb 2020 17:09:14 +0000
Message-ID: <81302.c592609882@nixpkgs.nixlore.dev>
In-Reply-To: <81302@nixpkgs.nixlore.dev>
References: <81302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81302#issuecomment-592609882
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NEWS looks OK:
```
============
Glade 3.22.2
============

	- canonicalize support-warning property name
	- Add snap packaging
	- GladeCommand: ignore special child types placeholders in add command.
	- GladeGtkWindow: mark titlebar placeholder as special child type.
	- Fix bug "Glade deletes all widgets when adding a Scrolled Window parent, but doesn't show it."

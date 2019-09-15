From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sun, 15 Sep 2019 02:39:06 +0000
Message-ID: <68608.c531529260@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-531529260
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

atk caused some issues for a few dependencies as the pc file no longer Requires `gobject`. I added both `glib` and `gobject` as the patch was easier that way, and it shouldn't really be a problem as `gobject` itself require `glib`.

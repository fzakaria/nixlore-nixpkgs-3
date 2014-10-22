From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support samba in lightweight version
Date: Wed, 22 Oct 2014 23:42:54 +0000
Message-ID: <4625.c60173269@nixpkgs.nixlore.dev>
In-Reply-To: <4625@nixpkgs.nixlore.dev>
References: <4625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4625#issuecomment-60173269
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can -- the idea, though, is that "heavyweight" gvfs is tied to the gnome-related stuff and used exclusively in gnome, and other things which use it can have samba support without any gnome dependencies pulled in.

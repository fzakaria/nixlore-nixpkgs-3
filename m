From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmediaart: doesn't build on master
Date: Wed, 09 Jan 2019 21:21:37 +0000
Message-ID: <53701.c452863652@nixpkgs.nixlore.dev>
In-Reply-To: <53701@nixpkgs.nixlore.dev>
References: <53701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53701#issuecomment-452863652
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an upstream issue with glib-2.58.2: https://gitlab.gnome.org/GNOME/glib/issues/1645

I'm testing the proposed fix at the moment: https://gitlab.gnome.org/GNOME/glib/merge_requests/578/diffs

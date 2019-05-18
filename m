From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-doc: build with meson, etc
Date: Sat, 18 May 2019 16:15:46 +0000
Message-ID: <61598.c493688637@nixpkgs.nixlore.dev>
In-Reply-To: <61598@nixpkgs.nixlore.dev>
References: <61598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61598#issuecomment-493688637
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we're hitting this: https://gitlab.gnome.org/GNOME/gtk-doc/issues/84
There's a proposed fix: https://gitlab.gnome.org/GNOME/gtk-doc/merge_requests/27

We'll alse need to target staging-next now, since the gtk-doc update have moved there.

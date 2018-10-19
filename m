From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: gio, gvfs-open and gnome-open are all absent
Date: Fri, 19 Oct 2018 17:33:11 +0000
Message-ID: <48677.c431439250@nixpkgs.nixlore.dev>
In-Reply-To: <48677@nixpkgs.nixlore.dev>
References: <48677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48677#issuecomment-431439250
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably add `glib.bin` to gnome's core package set though, so that gapplication, gdbus, gio and gsettings are available by default?

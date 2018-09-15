From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sat, 15 Sep 2018 14:18:06 +0000
Message-ID: <45950.c421577353@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421577353
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a `gtk-doc` without `dblatex` for `glib` makes things build, but something fails when it tries to install the docs, looks like it's in meson's `gnome.gtkdoc` function, but there's no useful error message, just `FAILED: meson-install`, so not sure what the problem is.

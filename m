From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sat, 15 Sep 2018 08:21:24 +0000
Message-ID: <45950.c421540681@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421540681
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to build documentation for glib it requires gtk-doc, which depends on glib? Meaning we would need to bootstrap gtk-doc with a glib lacking docs to avoid a cyclical reference.

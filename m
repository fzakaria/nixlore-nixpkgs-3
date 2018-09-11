From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 11 Sep 2018 21:04:00 +0000
Message-ID: <45950.c420424889@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-420424889
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more fixes at https://github.com/hedning/nixpkgs/commits/gnome-3.30:

- gnome-shell failed due to obsolete `--sysconfdir=/etc` flag
- nautilus now depends on libseccomp
- gnome-music now depends on libdazzle, libsoup and pygobject > 3.29.1
- upgraded gnome-panel to 3.30.0
- gnome-todo moved `meson_post_install.py`

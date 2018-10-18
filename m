From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 18 Oct 2018 10:47:49 +0000
Message-ID: <45950.c430963140@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-430963140
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't actually test `gitg` so it failed as it no longer ships with a `./configure`. So I switched it to meson. Not entirely sure if we need something to replace the make flags or not. It builds and runs fine at least. It seems that upstream is broken on macOS though: https://gitlab.gnome.org/GNOME/gitg/issues/145

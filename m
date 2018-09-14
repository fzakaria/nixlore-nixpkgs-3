From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 14 Sep 2018 13:32:57 +0000
Message-ID: <45950.c421359595@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421359595
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed something that probably should work for glib (as in it compiles, and the patchPhase results in a valid path): https://github.com/hedning/nixpkgs/commit/4b754a2db253a2c974675fff50cc03c2975ec58a

Though we'll might want to rework it after staging-next hits master (where `glib` has a `bin` output).

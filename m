From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 06 Sep 2018 14:31:43 +0000
Message-ID: <45950.c419115429@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-419115429
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the tracker failure is caused by the meson rpath issue (cannot reproduce with libsoup built with autotools).

Right, any idea how to debug this? Doing a `readelf -d` doesn't seem to produce anything weird at least (freenode is being weird and requiring registered nicks, which doesn't seem to work with matrix...).

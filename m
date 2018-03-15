From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Thu, 15 Mar 2018 12:11:01 +0000
Message-ID: <36893.c373355223@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373355223
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should get `gvfs` with `gnomeSupport` building (also `xfce.gvfs`):

- gnome3.gvfs: fix build: 0ccfa15a112b3b391d7bd715232ce50f8d4b3f4f

`evolution-data-server` only missed `gobjectIntrospection`:

- evolution-data-server: fix build: 126ab703fd61319c39e8bdc3e47a15aba367c86a

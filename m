From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 21:03:09 +0000
Message-ID: <36893.c373173925@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373173925
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets `gvfs` building (not sure about `gnome3.gvfs` though, as hydra isn't done with webkitgtk): https://github.com/hedning/nixpkgs/commit/506c707243890021cae8cc655bb3fc430fe3693a

`gnome-characters` seem to require `libunistring`: https://github.com/hedning/nixpkgs/commit/7c79d1a3a585d8e47d4f7fdfad051a0c2c40d008

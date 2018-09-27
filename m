From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 27 Sep 2018 15:03:42 +0000
Message-ID: <45950.c425127322@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-425127322
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dbusconfigdir` patch is now upstream for `gdm`: https://github.com/hedning/nixpkgs/commit/1d8d7b7b8b791ac3fd25d0fbd8af930f76413614

I tested `libsoup` without meson, but it didn't fix `hardinfo` or `gi-soup`. The last released `hardinfo` is pretty ancient (though there's some active development at https://github.com/lpereira/hardinfo/

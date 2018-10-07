From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sun, 07 Oct 2018 06:07:06 +0000
Message-ID: <45950.c427628619@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-427628619
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shotwell` failed build because the `postinstall.py` needed the usual thing.
The url for `gnome-notes` needed correcting.
And I fixed an oopsie in 15b037f327d331551c8ad7595b571be03b6a15f5
https://github.com/worldofpeace/nixpkgs/commits/gnome-3.30

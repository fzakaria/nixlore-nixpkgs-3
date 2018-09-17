From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Mon, 17 Sep 2018 15:53:50 +0000
Message-ID: <45950.c422071040@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-422071040
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty strange failure, which I'm able to reproduce: [playerctl](https://hydra.nixos.org/build/81609167/log) the path it's complaining about exists, so :man_shrugging:  

Switching to meson fixed it, though I had to turn off docs as it looks for a file in the wrong place.

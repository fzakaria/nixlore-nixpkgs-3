From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sun, 21 Oct 2018 17:46:02 +0000
Message-ID: <48754.c431688818@nixpkgs.nixlore.dev>
In-Reply-To: <48754@nixpkgs.nixlore.dev>
References: <48754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754#issuecomment-431688818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport:

[detached HEAD b76a8378eef] debootstrap: 1.0.107 -> 1.0.108 (#46294)
 Author: R. RyanTM <ryantm-bot@ryantm.com>
 Date: Tue Sep 11 14:38:42 2018 -0700
 1 file changed, 2 insertions(+), 2 deletions(-)
[detached HEAD 5b2a9767c5e] debootstrap: 1.0.108 -> 1.0.109
 Author: R. RyanTM <ryantm-bot@ryantm.com>
 Date: Thu Sep 20 16:41:18 2018 -0700
 1 file changed, 2 insertions(+), 2 deletions(-)
[detached HEAD 140867131c1] debootstrap: fix up paths to {chroot,unshare}, small clean up
 Author: Piotr Bogdan <ppbogdan@gmail.com>
 Date: Fri Oct 19 23:24:21 2018 +0100
 1 file changed, 67 insertions(+), 76 deletions(-)
 rewrite pkgs/tools/misc/debootstrap/default.nix (66%)

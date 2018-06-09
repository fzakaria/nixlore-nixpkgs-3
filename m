From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intltool-debian-patch_-_fix_"error:_cannot_down?= =?utf-8?q?load_perl-5.22.patch_f=E2=80=A6?=
Date: Sat, 09 Jun 2018 10:14:51 +0000
Message-ID: <41611.c395957388@nixpkgs.nixlore.dev>
In-Reply-To: <41611@nixpkgs.nixlore.dev>
References: <41611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41611#issuecomment-395957388
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sources.debian.org` is not under version control and should not be used with `fetchpatch` since debian removes these files eventually.

The original patch and the new version introduced here  can both be found in the new Debian GitLab repo : 
https://salsa.debian.org/gnome-team/intltool/commit/c71cd13604433d2f1dbac73de01268ab95f8b89e
and https://salsa.debian.org/gnome-team/intltool/commit/261b1e3026bf4e7782ef887bcdb54b6016beb955

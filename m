From: "curaloucura" <curaloucura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LSOF url is broken
Date: Wed, 29 Jul 2015 13:03:50 +0000
Message-ID: <9043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9043
X-GitHub-Login: curaloucura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current URL on nixpkgs/pkgs/development/tools/misc/lsof/default.nix is broken.  It seems the the ualberta.ca had some url updates.

Old link: ftp://sunsite.ualberta.ca/pub/Mirror/lsof/lsof_4.88.tar.bz2

I've got it working with a HTTP mirror at

http://mirrorservice.org/sites/lsof.itap.purdue.edu/pub/tools/unix/lsof/OLD/lsof_4.88.tar.bz2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9043

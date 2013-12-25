From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: install *.pc files (pkg-config)
Date: Wed, 25 Dec 2013 18:42:36 +0000
Message-ID: <1408.c31203465@nixpkgs.nixlore.dev>
In-Reply-To: <1408@nixpkgs.nixlore.dev>
References: <1408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1408#issuecomment-31203465
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux From Scratch[1](http://www.linuxfromscratch.org/lfs/view/development/chapter06/ncurses.html) uses the same trick as nixpkgs to provide "normal" ncurses library symlinks files when ncurses is built in "wide" mode. And they provide symlink from normal to wide *.pc file too. I'll update the pull.

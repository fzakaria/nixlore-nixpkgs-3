From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:48:38 +0000
Message-ID: <16255.c226299407@nixpkgs.nixlore.dev>
In-Reply-To: <16255@nixpkgs.nixlore.dev>
References: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255#issuecomment-226299407
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You definitely have a version mismatch. It should not be possible for a Qt 5.6.1 program to load `/nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/libqxcb.so`.

What desktop environment are you using? Can you open a terminal and tell me what the output of `echo $QT_PLUGIN_PATH` is?

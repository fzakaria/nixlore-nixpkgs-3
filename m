From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Mon, 10 Feb 2014 20:11:55 +0000
Message-ID: <1633.c34676613@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-34676613
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added commit a90105ddfb8f7ab45e72ac3d22cba991a01b96d5 for `e2fsprogs` to my `ncurses` branch. `e2fsprogs` also had the same problem with afs due to hard links.

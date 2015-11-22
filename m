From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions
Date: Sun, 22 Nov 2015 13:51:48 +0000
Message-ID: <11200.c158761013@nixpkgs.nixlore.dev>
In-Reply-To: <11200@nixpkgs.nixlore.dev>
References: <11200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11200#issuecomment-158761013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`utillinux` (without curses) is added automatically, so they collide. I think using `(hiPrio utillinuxCurses)` instead should make it work.

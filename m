From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sat, 07 Jan 2017 12:47:53 +0000
Message-ID: <21667.c271081876@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271081876
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makepkg from archlinux has a robust implementation to strip binaries:

https://git.archlinux.org/pacman.git/tree/scripts/libmakepkg/tidy/strip.sh.in

It also take care of libraries and static binaries.

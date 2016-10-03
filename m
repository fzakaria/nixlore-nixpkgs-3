From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Mon, 03 Oct 2016 04:26:27 +0000
Message-ID: <11167.c251024520@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#issuecomment-251024520
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream has [a pretty strange systemd service](https://github.com/knopwob/dunst/blob/f60131258a20d145e3e997d281d473f87f3cdcda/org.knopwob.dunst.service.in) which is the basis for [this AUR package](https://aur.archlinux.org/packages/dunst-service/). Could that hold the key to dunst not dying?

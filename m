From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KWin does not load decoration or cursor theme at first start
Date: Thu, 28 Jul 2016 03:46:31 +0000
Message-ID: <17009.c235793417@nixpkgs.nixlore.dev>
In-Reply-To: <17009@nixpkgs.nixlore.dev>
References: <17009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17009#issuecomment-235793417
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel , I have a bunch of patches for `startkde` (proper dbus detection, fixing references to invalid variables, total hang if a KDE startup script does `set -eu`) so I can take a look at this too. Should that patch go upstream or we just take it here?

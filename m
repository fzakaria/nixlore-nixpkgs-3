From: "d12frosted" <d12frosted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Sun, 16 Dec 2018 18:57:30 +0000
Message-ID: <25068.c447667004@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-447667004
X-GitHub-Login: d12frosted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still experience it on `18.09`. The workaround with `.xsession` file works.

`.xsession-errors` says that Window manager `xterm` not found. Though my window manager is `xmonad`.

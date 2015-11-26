From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver service: add xinitrc window manager
Date: Thu, 26 Nov 2015 18:56:13 +0000
Message-ID: <11273.c159977096@nixpkgs.nixlore.dev>
In-Reply-To: <11273@nixpkgs.nixlore.dev>
References: <11273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11273#issuecomment-159977096
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change looks good to me.
Also, based on what I can read [1], it seems that `~/.xinitrc` is used when the user start an `xserver` him self, while the `~/.xsession` is when the user login with a display manager.

[1] http://unix.stackexchange.com/a/47426

From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE Touchpad configuration UI not compatible with 'services.xserver.libinput.enable' set to 'true'.
Date: Mon, 30 Oct 2017 22:10:58 +0000
Message-ID: <30148.c340600206@nixpkgs.nixlore.dev>
In-Reply-To: <30148@nixpkgs.nixlore.dev>
References: <30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30148#issuecomment-340600206
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `xfce.xfce4settings` derivation is compiled w/o `libinput`. See upstream:

https://github.com/xfce-mirror/xfce4-settings/blob/c6761923759772417092165549cb3448f839b26d/configure.ac.in#L174-L178

This has been pestering me for a while, thanks.

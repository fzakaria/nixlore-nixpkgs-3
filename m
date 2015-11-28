From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver service: add xinitrc window manager
Date: Sat, 28 Nov 2015 15:45:11 +0000
Message-ID: <11273.c160313244@nixpkgs.nixlore.dev>
In-Reply-To: <11273@nixpkgs.nixlore.dev>
References: <11273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11273#issuecomment-160313244
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an `~/.xsession`, containing
`
#!/usr/bin/env bash
exec urxvtc
`
but I'm going to my normal i3 environment.

Am I doing it wrong? Is this not available in 15.09?

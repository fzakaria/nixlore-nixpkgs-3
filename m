From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generated xsession script shouldn't simply start window manager and then start desktop manager
Date: Mon, 09 Mar 2020 06:11:21 +0000
Message-ID: <82074.c596348080@nixpkgs.nixlore.dev>
In-Reply-To: <82074@nixpkgs.nixlore.dev>
References: <82074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82074#issuecomment-596348080
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend adding two additional attributes to DMs, the first is whether the DM is able to use an external WM, the second is a function that takes a WM and returns a string (the xsession script)

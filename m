From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Mon, 21 Dec 2015 20:47:15 +0000
Message-ID: <11817.c166413793@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-166413793
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat If I'm understanding you correctly, it doesn't seem to find `/etc/X11/atiogl.conf` or `libXinerama.so.1`. Are these problems that should somehow be fixed in the driver, or is it a problem with glxinfo itself?

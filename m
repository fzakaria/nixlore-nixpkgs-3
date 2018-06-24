From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 24 Jun 2018 19:49:57 +0000
Message-ID: <11079.c399782670@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-399782670
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK that's still an issue and I don't see any simple solutions except `LD_LIBRARY_PATH`.

Also, personally, I have a problem with autostarting the daemon in the first place. I think daemons are to be managed by service files, not by idiosyncratic startup login in libraries and dbus.

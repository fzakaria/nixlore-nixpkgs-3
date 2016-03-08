From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Splix version breaks printing on Samsung ML-2510
Date: Tue, 08 Mar 2016 12:38:35 +0000
Message-ID: <13734.c193767769@nixpkgs.nixlore.dev>
In-Reply-To: <13734@nixpkgs.nixlore.dev>
References: <13734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13734#issuecomment-193767769
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti in case this works, that part of cups really should be managed by nixos. I think that would boil down to generating `/etc/cups/ppd`. See https://bugs.launchpad.net/ubuntu/+source/cups/+bug/932882 http://linux.die.net/man/8/cups-genppdupdate

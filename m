From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsyslog not working as expected
Date: Fri, 21 Sep 2018 15:16:24 +0000
Message-ID: <47130.c423569216@nixpkgs.nixlore.dev>
In-Reply-To: <47130@nixpkgs.nixlore.dev>
References: <47130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47130#issuecomment-423569216
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well after digging some more I found a great article on the Arch wiki.

Needed to add ForwardToSyslog=yes to journald.conf to get this working. I'll make a PR for this.

https://wiki.archlinux.org/index.php/rsyslog

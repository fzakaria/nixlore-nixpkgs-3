From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofree: install manpage and COPYING file
Date: Wed, 20 Jan 2021 07:54:10 +0000
Message-ID: <88927.c763410229@nixpkgs.nixlore.dev>
In-Reply-To: <88927@nixpkgs.nixlore.dev>
References: <88927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88927#issuecomment-763410229
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 there is no official page for this package. Alternatively we could maybe add a ubuntu-manpages and debian-manpages derivation and link from those. I'm not sure though how large the man pages are that are provided by Debian and Ubuntu and if we want to add a large dependency only for the man page.

Maybe this is a larger issue... When I get around to it I'll write something up und Discourse.

Are you still interested in this PR?

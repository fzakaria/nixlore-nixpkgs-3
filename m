From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl 8.6.4 has manpages in strange locations
Date: Mon, 27 Nov 2017 16:28:50 +0000
Message-ID: <32103.c347237631@nixpkgs.nixlore.dev>
In-Reply-To: <32103@nixpkgs.nixlore.dev>
References: <32103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32103#issuecomment-347237631
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some are directly in `/man` instead of `/share/man` so the fixup seems to go wrong.

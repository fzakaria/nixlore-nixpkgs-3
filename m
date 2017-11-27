From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl 8.6.4 has manpages in strange locations
Date: Mon, 27 Nov 2017 17:46:21 +0000
Message-ID: <32103.c347264406@nixpkgs.nixlore.dev>
In-Reply-To: <32103@nixpkgs.nixlore.dev>
References: <32103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32103#issuecomment-347264406
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, nice.
I did a `find` to find packages like this, `tcl` seemed to be the only one (apart from a source folder) which had manpages in the wrong place, so we are doing pretty good.

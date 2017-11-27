From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl 8.6.4 has manpages in strange locations
Date: Mon, 27 Nov 2017 14:24:19 +0000
Message-ID: <32103.c347196130@nixpkgs.nixlore.dev>
In-Reply-To: <32103@nixpkgs.nixlore.dev>
References: <32103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32103#issuecomment-347196130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path you were testing is something old, as it depends on `glibc-2.21` (I got the closure from binary cache).

What's wrong about `share/man/man3/*.3*`?  I'm not so confident about existence of the "n" section, but other than that...

From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Tue, 12 Apr 2016 08:26:06 +0000
Message-ID: <14318.c208779334@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-208779334
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damien Cassou notifications@github.com writes:

> all these references to `/etc/X11` are broken. Does it make sense to
> try to fix those?

That's what I found as well, and fixing these links might fix the issue,
at least I think it's worth a try.

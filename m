From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Sun, 25 Nov 2018 21:48:55 +0000
Message-ID: <50927.c441476762@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441476762
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. Actually your PR made me wonder where Nixpkgs/NixOS was sourcing its /etc/mime.types and look at other distros.

FWIW Arch seem to use `mailcap` mime.types for `mutt` too. But they don't need to patch anything since the file will be available in its standard location under /etc.

On a side note: Debian sources moved to their GitLab on https://salsa.debian.org
Patches for mutt are under https://salsa.debian.org/mutt-team/mutt/tree/debian/1.10.1-2/debian/patches/

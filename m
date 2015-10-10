From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Sat, 10 Oct 2015 08:09:16 +0000
Message-ID: <10026.c147059499@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-147059499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to avoid updating faster than once a year, perhaps except some important bug fixes.

Well, the core stuff should be mirrored by us already. I think the critical point was between committing and getting to channels (and hashed-mirror, perhaps), so we might be good in that already, but I haven't really checked, I think. There's also the advantage that the _unpacked_ stuff is made fixed-output, so updates are no-op even if stdenv changes (except for the binaries, but those are small and from a single tarball).

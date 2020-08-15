From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 15 Aug 2020 15:45:17 +0000
Message-ID: <87973.c674414163@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#issuecomment-674414163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No hard opinion, but I'd probably put tools for zone-file generation separately, as they could be used more universally (typically in other DNS servers).
> 
> Where would you put it?

Probably somewhere inside the `lib` attribute (i.e. `lib/*.nix`), but I don't know if there would be consensus about it in the community.  It's true it seems way more specific than what I see in there now.  It could e.g. get moved there later after something like this PR gets merged.

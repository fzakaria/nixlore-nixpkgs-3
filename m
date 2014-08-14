From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add namecoin cryptocurrency
Date: Thu, 14 Aug 2014 19:20:17 +0000
Message-ID: <3135.c52230568@nixpkgs.nixlore.dev>
In-Reply-To: <3135@nixpkgs.nixlore.dev>
References: <3135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3135#issuecomment-52230568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please:
- use `stdenv.lib.licenses.mit`,
- move yourself into lib/maintainers.nix,
- use directly `namecoin-qt` for the attribute name as well.

I'm sorry for the large latency. You can (force-) push to the same branch to update the PR.

@offlinehacker: I thought you already had some namecoin, or not?

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Fri, 03 Aug 2018 09:23:14 +0000
Message-ID: <44322.c410197714@nixpkgs.nixlore.dev>
In-Reply-To: <44322@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#issuecomment-410197714
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really in favor of this, since this kind of function has basically no discoverability: there is no way to discover or use this function without reading the source code.

Also, we should really stop adding things that are not packages (such as functions) to `pkgs`.

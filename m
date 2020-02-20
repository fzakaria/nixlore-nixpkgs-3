From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node2nix doesn't support the `nodejs-13_x` packageset
Date: Thu, 20 Feb 2020 16:21:30 +0000
Message-ID: <78044.c589164247@nixpkgs.nixlore.dev>
In-Reply-To: <78044@nixpkgs.nixlore.dev>
References: <78044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78044#issuecomment-589164247
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. I would not drop the whole package set. Having per-software derivations would add way to many generated node packages into nixpkgs since the node dependency graphs are insanely large.

From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 07:30:54 +0000
Message-ID: <41375.c394066365@nixpkgs.nixlore.dev>
In-Reply-To: <41375@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#issuecomment-394066365
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to consider: I'm not 100% sure if this would trigger a hydra build with `pkgs.mosh.override { inherit = true; }` - if someone could confirm that or tell me on how to add it, I'd be gratefui.

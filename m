From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: include goDeps in nix-shell GOPATH
Date: Tue, 30 Aug 2016 17:46:06 +0000
Message-ID: <16297.c243521189@nixpkgs.nixlore.dev>
In-Reply-To: <16297@nixpkgs.nixlore.dev>
References: <16297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16297#issuecomment-243521189
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm @chris-martin @qknight -- this change works well for me on a recent nixpkgs checkout and fixes a regression introduced by #16017.

Can we merge it, or is there additional required testing, documentation, or development work?

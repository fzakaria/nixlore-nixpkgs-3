From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: include goDeps in nix-shell GOPATH
Date: Wed, 29 Jun 2016 21:21:52 +0000
Message-ID: <16297.c229492806@nixpkgs.nixlore.dev>
In-Reply-To: <16297@nixpkgs.nixlore.dev>
References: <16297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16297#issuecomment-229492806
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight I'm looking at nix code to see if I can generate and parse nix expressions easily from Go to replace JSON in `go2nix`, as it was mentioned few times as a better overall solution. I'll come back to `nix-shell` and Go package development after few more experiments, holding your request for now.

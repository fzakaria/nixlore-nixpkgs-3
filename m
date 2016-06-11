From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] wip: goPackages.gx and gx-go
Date: Sat, 11 Jun 2016 14:27:51 +0000
Message-ID: <15914.c225365670@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914#issuecomment-225365670
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rardiol we changed the way `goPackages` work in https://github.com/NixOS/nixpkgs/pull/16017
There's no `go-packages.nix` and every Go program should have its own nix derivation with dependencies defines in JSON file, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.xml
However, you can generate new `gx` derivation automatically using https://github.com/kamilchm/go2nix
Feel free to report issues to `go2nix` if you find it lacks something or needs more documentation.

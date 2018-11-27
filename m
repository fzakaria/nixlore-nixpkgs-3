From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: init latest
Date: Tue, 27 Nov 2018 22:32:37 +0000
Message-ID: <51147.c442243419@nixpkgs.nixlore.dev>
In-Reply-To: <51147@nixpkgs.nixlore.dev>
References: <51147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51147#issuecomment-442243419
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the version of this package should be in the format `unstable-YYYY-MM-DD` with that date being from the commit.
> ##### https://nixos.org/nixpkgs/manual/#sec-package-naming

Also are we sure we can just override the default conky?
Lots of things have changed in the [118 commits](https://github.com/brndnmtthws/conky/compare/v1.10.8...master)  since the last release.

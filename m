From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Thu, 14 May 2020 14:41:14 +0000
Message-ID: <86036.c628680443@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-628680443
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do keep a `go_1_12` in `pkgs/top-level/aliases.nix` which returns a `throw "go_1_12 has been removed";` - if we decide to keep `go_1_13` removed, it should probably still be in there for consistency.

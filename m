From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] all-packages: move aliases to aliases.nix
Date: Fri, 01 Jun 2018 20:02:01 +0000
Message-ID: <39686.c393993847@nixpkgs.nixlore.dev>
In-Reply-To: <39686@nixpkgs.nixlore.dev>
References: <39686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39686#issuecomment-393993847
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A thumb rule could be buildability of nixpkgs with config.skipAliases = true.

I would agree at least if you substitute "buildability" with "eval". Aliases should not affect the building of anything.

Right now I think skipAliases will always fail but we can definitely improve that.

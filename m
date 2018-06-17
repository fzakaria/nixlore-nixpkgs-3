From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Sun, 17 Jun 2018 15:11:10 +0000
Message-ID: <41393.c397885269@nixpkgs.nixlore.dev>
In-Reply-To: <41393@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#issuecomment-397885269
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the default config so that it reflects exaclty (notwithstanding my mistakes) the current common-config.nix.
When I try to run `nox-review wip --against=upstream/master` I get this kind of error http://nixpaste.lbr.uno/-fsL_q4k?nix   so I accept any tip on how to tackle this kind of "infinite recursion" problem

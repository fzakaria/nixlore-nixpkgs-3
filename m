From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 16:08:49 +0000
Message-ID: <78798.c580327476@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-580327476
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `LD_LIBRARY_PATH` is much worse than `PATH` since it overrules the libraries applications were linked against (through `DT_RUNPATH` ELF header).

Yeah, maybe this isn't such a good idea :) I guess I need a LD_LIBRARY_PATH_AFTER for this to work like I want it to.

From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSnapshot: Add package
Date: Wed, 17 Sep 2014 11:41:27 +0000
Message-ID: <4074.c55881931@nixpkgs.nixlore.dev>
In-Reply-To: <4074@nixpkgs.nixlore.dev>
References: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074#issuecomment-55881931
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it, and cargoSnapshot works perfectly.

I'll have to try to create cargo2nix some day. What approach would you take for that : take the Cargo.lock file and generate a nix file with fetchgit and some hacks, or make some fetchcargo nix directive using the new "cargo fetch" command ?

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 18:04:39 +0000
Message-ID: <67510.c524964691@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-524964691
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I have zero experience with both crystal and shards, I just followed what the mint derivation was doing. Maybe `crystal` is preferable here because it also allows the compilation of the single `crystal2nix.cr` file, whereas shards I'd think would need a shard.yaml file.

`shards` seems to automatically know what file to build though, so maybe that would be nice to support too (in the future?).

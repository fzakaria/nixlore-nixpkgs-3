From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Sat, 29 Mar 2014 04:10:32 +0000
Message-ID: <1875.c38986362@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-38986362
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And is there any way we can have something akin to `mutableUsers = false`, where all of the traditionally mutable grsec configuration is actually managed by nix? Would be useful for deployments I expect.

From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix rustc and cargo override optimization
Date: Wed, 16 Dec 2026 22:38:10 +0000
Message-ID: <603381.c7788075783@nixpkgs.nixlore.dev>
In-Reply-To: <603381@nixpkgs.nixlore.dev>
References: <603381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603381#issuecomment-7788075783
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> im hoping we don't have to use buildRustCrate before rustc

It's used by crate2nix, which is the preferred bootstrap-solution right?

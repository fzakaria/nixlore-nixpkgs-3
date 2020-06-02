From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: build-rust-crate: fix for binary crate building.
Date: Tue, 02 Jun 2020 11:39:10 +0000
Message-ID: <64385.c637482848@nixpkgs.nixlore.dev>
In-Reply-To: <64385@nixpkgs.nixlore.dev>
References: <64385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64385#issuecomment-637482848
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think the issue has been fixed, it’s not a blocker for me personally, but some binary crates will still fail to build using buildRustCrate.

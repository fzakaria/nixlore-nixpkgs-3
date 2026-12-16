From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix rustc and cargo override optimization
Date: Wed, 16 Dec 2026 22:45:15 +0000
Message-ID: <603381.c7788239236@nixpkgs.nixlore.dev>
In-Reply-To: <603381@nixpkgs.nixlore.dev>
References: <603381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603381#issuecomment-7788239236
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is used by crate2nix (or any other solution we don't want cargo in), i'm just hoping we can build a rustc before building upki. but we'll see.

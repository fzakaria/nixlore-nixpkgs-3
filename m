From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix darwin build
Date: Tue, 09 Aug 2016 05:45:50 +0000
Message-ID: <17584.c238459420@nixpkgs.nixlore.dev>
In-Reply-To: <17584@nixpkgs.nixlore.dev>
References: <17584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17584#issuecomment-238459420
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should backport those changes to https://github.com/NixOS/nixpkgs/pull/17316

Can someone check if the `cargo search` segfault also happens when fetching the crates.io index? Testable via `rm -rf ~/.cargo/registry; cargo build` in any rust project directory.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Fri, 12 Oct 2018 05:24:00 +0000
Message-ID: <44386.c429207952@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#issuecomment-429207952
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remade the PR. Fixed merge conflicts (without reverting the other changes). Added the one-liner to fix the source files in the other derivation, which enabled it to build successfully (with tests) for me on a box with nix.useSandbox enabled. If it times out while running the tests again, I could push up a PR disabling the tests.

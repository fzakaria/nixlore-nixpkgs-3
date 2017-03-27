From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.15.1 -> 1.16.0, cargo: 1.16.0 -> 1.17.0, bootstrap: 1.14.0 -> 1.15.1
Date: Mon, 27 Mar 2017 20:12:57 +0000
Message-ID: <24141.c289571411@nixpkgs.nixlore.dev>
In-Reply-To: <24141@nixpkgs.nixlore.dev>
References: <24141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24141#issuecomment-289571411
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Mac to test unfortunately so I can't comment on that, but I did notice in the nix expression that there are 2 tests that were disabled due to them being specific to LLVM 3.9. I re-enabled them since LLVM 3.9 is now used with Rust.

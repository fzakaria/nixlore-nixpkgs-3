From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 03 Aug 2019 16:21:40 +0000
Message-ID: <34034.c517936685@nixpkgs.nixlore.dev>
In-Reply-To: <34034@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#issuecomment-517936685
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/build-support/rust/fetchcargo.nix` now keeps the output of `cargo vendor` which means that it should work with git dependencies in theory. If anyone wants to test that, I will close the PR in the mean time.

https://github.com/NixOS/nixpkgs/blob/4e8a8a13ef6f730b7f785483a1ef79512a20a6fe/pkgs/build-support/rust/fetchcargo.nix#L46

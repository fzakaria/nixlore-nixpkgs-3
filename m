From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Fri, 05 Jul 2019 20:07:27 +0000
Message-ID: <64313.c508852014@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508852014
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC I added each of those test cases as I was observing build errors with them not just because I thought so. It could be that upstream cargo no longer does this but older crates might have done it. I vaguely remember cargo having an older (`legacy`?) build path and a newer one. Maybe that was cleaned up?

@dnaq do you mind opening a PR that updates `build-crate.nix` and changes the corresponding tests in `pkgs/build-support/rust/build-rust-crate/test`?

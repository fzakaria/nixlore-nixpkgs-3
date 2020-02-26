From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 26 Feb 2020 03:01:01 +0000
Message-ID: <79975.c591213305@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591213305
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @B4dM4n / @Ma27 `cargo-make` and `rink` are both fixed by #80262, along with anything else that has custom patches or fetcher mutations for the Cargo.lock files. It's been open for a week and a half, waiting for a merge. I think it's good to go though as I've addressed all the PR feedback.

mass rustc rebuilds are tough to review. Rustc seems to mistake my RAM for an all-you-can-eat buffet, and proceeds to consume all of my 32GBs. Linux in a memory-starved environment doesn't handle it very well. Xserver essentially grinds to a halt, and certain processes begin to perform seppuku.

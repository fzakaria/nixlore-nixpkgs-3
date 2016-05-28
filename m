From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: 0.9.0 -> 0.10.0 (homu-tmp)
Date: Sat, 28 May 2016 12:59:37 +0000
Message-ID: <15774.c222307339@nixpkgs.nixlore.dev>
In-Reply-To: <15774@nixpkgs.nixlore.dev>
References: <15774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15774#issuecomment-222307339
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rushmorem `cargo-0.10.0` (https://github.com/rust-lang/cargo/commit/10ddd7d5b3080fb0fa6c720cedca64407d4ca2f9) builds just fine for me with `rustc-1.9.0`. I didn't update `cargoSnapshot` though, so maybe that's why.

As for the hashes: They are definitely _not_ ignored on my site. Are you building without chroot-support?

From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix glibc build
Date: Wed, 24 Jan 2018 21:22:52 +0000
Message-ID: <34205.c360277682@nixpkgs.nixlore.dev>
In-Reply-To: <34205@nixpkgs.nixlore.dev>
References: <34205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34205#issuecomment-360277682
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that irritates me is that the test [remains unchanged in newest `rustc` version](https://github.com/rust-lang/rust/blob/766bd11c8a3c019ca53febdcd77b2215379dd67d/src/test/run-pass/out-of-stack.rs). How can that compile? Anyway, I think disabling the test is absolutely sufficient for `release-17.09`.

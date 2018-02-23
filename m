From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Set target_os to "macos" on darwin
Date: Fri, 23 Feb 2018 23:21:38 +0000
Message-ID: <33137.c368167468@nixpkgs.nixlore.dev>
In-Reply-To: <33137@nixpkgs.nixlore.dev>
References: <33137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33137#issuecomment-368167468
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the late response
> Could you provide a small example to test this?

Sure! but I'm not sure what you might consider a test. `CARGO_CFG_TARGET_OS` is recommended for writing [build.rs scripts](https://kazlauskas.me/entries/writing-proper-buildrs-scripts.html) and in darwin is set to ["macos"](https://github.com/rust-lang/rust/blob/8e7a609e635b728eba65d471c985ab462dc4cfc7/src/librustc_back/target/x86_64_apple_darwin.rs#L29), there are [various](https://github.com/nagisa/rust_libloading/blob/c8e30e227f643e45184c6c2e243ec44b9ea69e81/build.rs#L15) [examples](https://github.com/mitsuhiko/rust-runas/blob/6692f6804c1f708141417e713b82f70546a4fa0e/build.rs#L12) [around](https://github.com/chucklefish/rlua/blob/master/build.rs#L16)

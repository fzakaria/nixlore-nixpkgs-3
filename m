From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Cross-Compiler doesn't build
Date: Sat, 01 Feb 2020 05:01:02 +0000
Message-ID: <68804.c580992859@nixpkgs.nixlore.dev>
In-Reply-To: <68804@nixpkgs.nixlore.dev>
References: <68804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68804#issuecomment-580992859
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have much luck with natively built cross-compiling `rustc`s, but cross-compilation using prebuilt toolchains available in `nixpkgs-mozilla` has been working great for me, with Linux aarch64 and even Windows x86_64 as targets: https://github.com/Holo-Host/holo-nixpkgs/blob/a26629037ea6ef966fb5c0594b5d501003fbbb55/overlays/holo-nixpkgs/default.nix#L268-L287

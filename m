From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC as a test case for complications with cross-compiling
Date: Sat, 14 Jan 2017 02:52:39 +0000
Message-ID: <21874.c272596283@nixpkgs.nixlore.dev>
In-Reply-To: <21874@nixpkgs.nixlore.dev>
References: <21874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21874#issuecomment-272596283
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've been glaring at GHC for a while for being horrible here.

Rustc is a bit closer and I hope to soon push it over the edge: see https://github.com/Ericson2314/rfcs/blob/cargo-libstd/text/0000-cargo-libstd-awareness.md which ironically Cabal does get right. The key thing will be when Cargo does do this, a simple `cargo build` can build a rustc binary (single bootstrapping stage) or standard library.

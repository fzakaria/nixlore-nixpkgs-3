From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-gc: init at 0.1.6
Date: Sun, 23 Sep 2018 14:06:00 +0000
Message-ID: <44968.c423819060@nixpkgs.nixlore.dev>
In-Reply-To: <44968@nixpkgs.nixlore.dev>
References: <44968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44968#issuecomment-423819060
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of the tagging scheme is that the `wasm-gc-api-*` tags concern the API of `wasm-gc` (as usable from Rust), while the `0.1.6`-like tags concern `wasm-gc` (the executable), in the same way that https://crates.io/crates/wasm-gc-api is 0.1.11 and https://crates.io/crates/wasm-gc is 0.1.6. :)

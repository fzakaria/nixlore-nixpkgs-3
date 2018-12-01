From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Sat, 01 Dec 2018 11:18:12 +0000
Message-ID: <50452.c443419034@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-443419034
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently tweaking this to try and compile Rust to WASM. This would be very cool, but doesn't work yet. When called with Cargo, Rustc generates perfect WASM. When called with Nix, Rustc does generate WASM, but it is not usable.

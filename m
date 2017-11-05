From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 05 Nov 2017 06:56:45 +0000
Message-ID: <31150.c341953180@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341953180
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not nixify `generate-nix-pkg` and put it into nixpkgs vs having to install it via `cargo install generate-nix-pkg`. Might it not be a good idea to call it `cargo2nix` or something to that effect, as `generate-nix-pkg` is quite ambiguous within the context of nixpkgs.

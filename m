From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 25 Nov 2017 19:52:25 +0000
Message-ID: <31150.c346962164@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346962164
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier To be clear I'm talking about a dependency that's a cargo crate. I depend on crates A through Y, those crates depend on Z, Z has a trivial bug that I wanted to patch. Cargo has some features to facilitate that, but I think with carnix I need to edit the generated nix file to add a `src = ...` pointing at my local, patched copy of Z.

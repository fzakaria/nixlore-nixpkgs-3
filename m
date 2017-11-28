From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 13:23:06 +0000
Message-ID: <31150.c347521841@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347521841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I suppose it is hanging in the loop mentioned here: https://nest.pijul.com/pmeunier/nix-rust/discussions/7 This is caused by: https://github.com/grahamc/ofborg/blob/master/ofborg/Cargo.lock#L60

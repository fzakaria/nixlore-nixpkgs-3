From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is not very nix-ish
Date: Tue, 05 Mar 2019 02:53:24 +0000
Message-ID: <11144.c469515448@nixpkgs.nixlore.dev>
In-Reply-To: <11144@nixpkgs.nixlore.dev>
References: <11144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-469515448
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lifranc cargo has a lot of stuff in it that would be hard to maintain in a rewrite (features, editions, etc.), as long as nix has fully control over building each crate, what's wrong with building it with cargo?

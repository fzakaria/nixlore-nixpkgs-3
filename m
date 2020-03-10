From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Tue, 10 Mar 2020 19:43:30 +0000
Message-ID: <77752.c597277921@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-597277921
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildRustCrate`/`node-packages.nix` explicitly-dependency-passing style is much more in line with the Nix(pkgs) model; the increase in verbosity is also an increase in flexibility and purity, and IIRC there's been some movement to try and remove uses of the fixed-output-derivation-using `buildRustPackage` from nixpkgs.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about lua ecosystem progress
Date: Sun, 25 Jan 2026 17:43:35 +0000
Message-ID: <56398.c3797005143@nixpkgs.nixlore.dev>
In-Reply-To: <56398@nixpkgs.nixlore.dev>
References: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398#issuecomment-3797005143
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictDeps enabled by default currently in staging https://github.com/NixOS/nixpkgs/pull/478031 
also in staging a busted check hook https://github.com/NixOS/nixpkgs/pull/481930 to make enabling tests easier.

Since my last message, lua has a new package manager "lux" written by gifted nixers, which should work better with nix than luarocks, especially regarding lockfiles (completely ignored in nix for luarocks since it's a mess and no package uses it). If anyone is interested in contributing a buildLuxPackage let us know https://github.com/lumen-oss/lux/issues/1266 :)

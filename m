From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is not very nix-ish
Date: Sat, 22 Sep 2018 17:55:45 +0000
Message-ID: <11144.c423761846@nixpkgs.nixlore.dev>
In-Reply-To: <11144@nixpkgs.nixlore.dev>
References: <11144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-423761846
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's generating very large expressions.

All the language infrastructures are hitting this. I really want to open the discussion on import-from-derivation to fix the problem once and for all.

From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge nix-shell and build environments of haskell derivations
Date: Thu, 12 Feb 2015 12:14:13 +0000
Message-ID: <6307.c74061502@nixpkgs.nixlore.dev>
In-Reply-To: <6307@nixpkgs.nixlore.dev>
References: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307#issuecomment-74061502
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga You don't need a separate `.env` attribute for haskell derivations anymore. This means that you can use `nix-build` and `nix-shell` on the same derivation, and also that the build environment more closely mirros the nix-shell environment

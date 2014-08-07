From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: haskell xorshift
Date: Thu, 07 Aug 2014 20:49:27 +0000
Message-ID: <3483.c51529619@nixpkgs.nixlore.dev>
In-Reply-To: <3483@nixpkgs.nixlore.dev>
References: <3483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3483#issuecomment-51529619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monocell, @aycanirican, please do not edit files that were generated with cabal2nix manually. Those edits will be lost within a day or two because we continuously re-generate all Haskell expressions with the latest version of the tool.

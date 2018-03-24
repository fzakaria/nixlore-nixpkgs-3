From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Sat, 24 Mar 2018 22:31:12 +0000
Message-ID: <27170.c375929641@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-375929641
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I end up needing to use `nix-shell -p ...<some framework>...` these days in order to be able to use Cabal directly. I suppose that makes sense.

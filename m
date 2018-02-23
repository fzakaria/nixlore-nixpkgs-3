From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage: update snapshot of 'all-cabal-hashes' repo for callHackage
Date: Fri, 23 Feb 2018 15:01:35 +0000
Message-ID: <31305.c368033202@nixpkgs.nixlore.dev>
In-Reply-To: <31305@nixpkgs.nixlore.dev>
References: <31305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31305#issuecomment-368033202
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to see `all-cabal-hashes` get more frequently updated. In the meantime you can override it in an overlay [like this](https://github.com/vaibhavsagar/experiments/blob/d942002b29d806576aee18108b31169c936d98ad/idris/shell.nix#L4-L7).

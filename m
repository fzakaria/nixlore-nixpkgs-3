From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-optimise: do not run in container
Date: Wed, 10 Oct 2018 10:15:19 +0000
Message-ID: <48098.c428517507@nixpkgs.nixlore.dev>
In-Reply-To: <48098@nixpkgs.nixlore.dev>
References: <48098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48098#issuecomment-428517507
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular PR has no negative effects and the discussion concerning disabling scheduled optimisations looks like it needs to be had separately from this. 

Does anybody have any specific concerns about this change? If not, we should go ahead and merge this and we can always rip out the scheduled option at a later stage.

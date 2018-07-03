From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] programs/nix-index.nix: init module
Date: Tue, 03 Jul 2018 14:41:46 +0000
Message-ID: <40679.c402181640@nixpkgs.nixlore.dev>
In-Reply-To: <40679@nixpkgs.nixlore.dev>
References: <40679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40679#issuecomment-402181640
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make more sense to create a package from this, so you can do `(import <nixpkgs> {}).nix-locate-cached`. Completion scripts can be installed in the shells respective path in $out. This would also allow non-NixOS users to use this.

Have you done some more work on this? I might try to help with this when I have time.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 05:36:51 +0000
Message-ID: <56110.c465868514@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465868514
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bit the bullet and just changed everything that needs fixing for this to become a noop for `nix-env -qaP` diff. I.e. now this can be used as-is with current nixpkgs. I also added an example of one use flag for `mpv` here for illustrative purposes. The OP was updated to reflect all of this.

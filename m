From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add isGNU and isClang attributes to cc-wrapper
Date: Wed, 13 May 2015 17:48:15 +0000
Message-ID: <7817.c101757261@nixpkgs.nixlore.dev>
In-Reply-To: <7817@nixpkgs.nixlore.dev>
References: <7817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7817#issuecomment-101757261
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy `wrapCC` checks the given `baseCC` to determine whether it's gcc or clang. It doesn't require an extra argument (https://github.com/gridaphobe/nixpkgs/blob/cc-wrapper-isgnu-isclang/pkgs/top-level/all-packages.nix#L4483-L4484)

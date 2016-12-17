From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Sat, 17 Dec 2016 15:30:50 +0000
Message-ID: <20637.c267768726@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267768726
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to patch `node2nix` to support importing a `yarn.lock` file in https://github.com/svanderburg/node2nix/pull/28.

It was actually a lot less work than I anticipated.

I'm closing this issue and proposing that we move the discussion to that PR.

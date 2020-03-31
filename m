From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node2nix doesn't support the `nodejs-13_x` packageset
Date: Tue, 31 Mar 2020 19:20:13 +0000
Message-ID: <78044.c606822896@nixpkgs.nixlore.dev>
In-Reply-To: <78044@nixpkgs.nixlore.dev>
References: <78044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78044#issuecomment-606822896
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I forgot to follow through this one.

The required changes have been merged to node2nix and a new 1.8.0
release has been issued. I just checked the current master, we the
various packageset have been regenerated.

We still did not adressed who/what(bot?) should be responsible to run
the generate.sh script periodically

That said, I think we're good for this issue. Closing.

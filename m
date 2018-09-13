From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 20:07:43 +0000
Message-ID: <46534.r155249340@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#pullrequestreview-155249340
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general it does make me uneasy to see all this cross stuff (especially fun when I'm working on the stdenv bootstrap and lots of unfamiliar stuff 😁) and random mentions of musl throughout the diff contexts, but I guess we'll see how hard it ends up being to maintain.

Putting it this way: I do want the functionality, but don't want to see it 😄but if I have to choose between seeing it and not having the functionality, I'll take the functionality

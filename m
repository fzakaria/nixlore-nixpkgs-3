From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 29 Aug 2018 08:14:02 +0000
Message-ID: <45670.c416865818@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-416865818
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ Thanks. Yeah, If I were you, I would concentrate the effort on `pki.nix`, which handles all of the TLS-stuff. Much of what happens in all the cluster component files haven't changed that much. Just me polluting the diff, because I moved a lot of code around. Sorry about that.

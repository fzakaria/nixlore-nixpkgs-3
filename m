From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport] corebird: drop discontinued package and replace with cawbird
Date: Wed, 02 Oct 2019 22:29:02 +0000
Message-ID: <70287.c537708220@nixpkgs.nixlore.dev>
In-Reply-To: <70287@nixpkgs.nixlore.dev>
References: <70287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70287#issuecomment-537708220
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Can you revert the merged master PR for me or shall I create a revert PR?

I'm not sure what needs to be reverted?
We just need a commit to move the `throw` to aliases.nix and another for a release note.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Thu, 29 Aug 2019 00:52:06 +0000
Message-ID: <67510.c525976966@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-525976966
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Since we need this functionality anyways for `crystal2nix`, I'd say let's just leave it at this for now. Adding a way of using `shards` to build packages is probably not worth it right now because there's almost no crystal packages, can always be added later though.

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 04 May 2020 11:31:17 +0000
Message-ID: <86699.c623409890@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-623409890
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt Thanks for working on this.

There are frequently contributors that ask if there is an easy way to regenerate the hackage package set, normally for testing changes they have made.

Here is the most recent: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419323200

I think having something like this in nixpkgs would be nice, mostly for the people like the above link.

I have some specific questions about this PR though, so I'll ask those questions inline.

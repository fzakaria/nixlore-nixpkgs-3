From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Fri, 25 Dec 2026 08:06:12 +0000
Message-ID: <606511.c8060536402@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#issuecomment-8060536402
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225080612.pfNu616LATsib-EIBb5opBPu1uvZRwWDUQMmafzfjeU@z>

I'm not sure why CI is failing with `error: attribute 'teams' missing`.

Edit: I think it's because `orioledb` doesn't have those.

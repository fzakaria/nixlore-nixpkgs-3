From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS file for review requests
Date: Sat, 22 Jul 2017 16:20:34 +0000
Message-ID: <27499.c317193955@nixpkgs.nixlore.dev>
In-Reply-To: <27499@nixpkgs.nixlore.dev>
References: <27499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27499#issuecomment-317193955
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just get rid of .mention-bot and put that in CODEOWNERS for now? It looks like CODEOWNERS is a little bit more standardized than mention bot and besides I don't think mention bot is even working now.

Yes I can make that change. `mention-bot` has indeed been broken for a while again.

One thing by the way to think about. When opening PR's to forks of this repo, those listed in this file will be notified as well (if the fork has the `CODEOWNERS` file).

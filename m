From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Wed, 21 Aug 2019 12:41:40 +0000
Message-ID: <22357.c523439026@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-523439026
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware they were EOL'ing at the end of this year, I'll fix up the remaining larger issues (IIRC only Erlang) and then merge, then the rest will be fixed with ZHF. I'll also try and cherry-pick the smaller parts to other PRs to get parts in faster.

This is updating to openssl 1.1.1 anyway as openssl 1.1 changed the versioning and 1.1.1 is at least API-compatible to 1.1.0.

Also I'll base this on master as it has its own hydra jobset. (I'm also continuously coordinating with @lheckemann for 19.09)

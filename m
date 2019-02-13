From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.cryptography{,_vectors}: 2.4.2 -> 2.5
Date: Wed, 13 Feb 2019 19:48:17 +0000
Message-ID: <54488.c463341467@nixpkgs.nixlore.dev>
In-Reply-To: <54488@nixpkgs.nixlore.dev>
References: <54488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54488#issuecomment-463341467
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh will you merge this when ready or should I do it?

I did rebuild all Python packages after opening this PR to make sure there are no failures due to pinned versions (2.4.x) or a missing `idna` dependency and I also ran a few manual checks. I didn't notice anything problematic and assume that this should be fine, at least mostly (though I obviously cannot guarantee it).

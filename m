From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.30.0, sqlite-analyzer: 3.28.0 -> 3.30.0, resolves #70127 and #68583
Date: Wed, 23 Oct 2019 07:36:01 +0000
Message-ID: <70593.c545311774@nixpkgs.nixlore.dev>
In-Reply-To: <70593@nixpkgs.nixlore.dev>
References: <70593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70593#issuecomment-545311774
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW sqlite 3.30.1 has been released! \o/
In my own testing/usage there were no new failures and the existing problems re:sqlalchemy and APSW are still present.

Could you open a PR? I think we can keep that one for the next iteration. Most things have already been built now with 3.30.0.

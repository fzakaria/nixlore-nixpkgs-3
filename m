From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-sipsimple: 2.6.0 -> 3.0.0 (with all dependencies)
Date: Sat, 12 Mar 2016 21:22:28 +0000
Message-ID: <13858.c195810672@nixpkgs.nixlore.dev>
In-Reply-To: <13858@nixpkgs.nixlore.dev>
References: <13858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13858#issuecomment-195810672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, good job. Typically it is easiest if commits that depend on each other are in the same PR. If one of the commits has a big impact, it is often better to consider that one separate.

I couldn't find any other package that depends on `python-gnutls` with `git grep python-gnutls`. So go ahead, update the packages and add those updates that are needed for this PR to this PR.

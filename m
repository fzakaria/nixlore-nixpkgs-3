From: "Quarub" <Quarub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Wed, 29 May 2019 20:36:28 +0000
Message-ID: <55812.c497099398@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-497099398
X-GitHub-Login: Quarub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confused, I'm looking at https://github.com/FRidh/nixpkgs/tree/manylinux1 and not seeing any `autoPatchelfHook` in the 2 commits there. Could you explain further?

@thomasjm I guess FRidh wants you to **add** something like `setupHook = ''autoPatchelfHook'';` into the `[...]/manylinux1/default.nix` file in FRidh's branch. Then use the branch for the merge request (?)

Anyway, using the branch with the modification I was able to build some derivations I was previously not able to. Thanks to both of you.

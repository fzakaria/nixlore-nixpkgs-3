From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.9.8 -> 0.9.10
Date: Thu, 21 Nov 2019 09:20:07 +0000
Message-ID: <73719.c556993505@nixpkgs.nixlore.dev>
In-Reply-To: <73719@nixpkgs.nixlore.dev>
References: <73719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73719#issuecomment-556993505
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off: none of the bullet points are hard requirements, except being fine with the licencing as outlined in CONTRIBUTING.md.

As for nix-review, I'm not entirely sure. I think it's for testing _unstaged_ changes in your git checkout, which is of course quite an individual workflow preference. In addition, since endless-sky is a leaf package (nothing depends on it), there's not much point in using it beyond checking if ES itself builds.

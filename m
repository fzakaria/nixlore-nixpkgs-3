From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Sat, 03 May 2014 09:43:05 +0000
Message-ID: <2428.c42100819@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-42100819
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9fe1a482aaa3f36058daedfeba28d1d51134ade0 will probably fail on 32-bit if the snapshot is new enough: see [this thread on ghc-devs](http://www.haskell.org/pipermail/ghc-devs/2014-May/004868.html). As I mention on the PR, that's the reason I don't pick the most recent snapshot I had available and the fix for the issue is not upstream yet.

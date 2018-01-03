From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: bootstrap 8.2.2 with 8.2.1-binary.
Date: Wed, 03 Jan 2018 20:53:50 +0000
Message-ID: <33350.c355124212@nixpkgs.nixlore.dev>
In-Reply-To: <33350@nixpkgs.nixlore.dev>
References: <33350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33350#issuecomment-355124212
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests show almost no regressions. The nixpkgs diff since the last one also includes a bunch of unrelated changes (Haskell version bumps, my cross big rebuild, etc), so I'm going to say those few regressions are not this PR's fault. Also I need this PR merged for cross ghc, so I'm going to go ahead and merge it.

@peti hope that is ok.

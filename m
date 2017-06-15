From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc821: init at 8.2.1-rc2 (a.k.a., 8.2.0.20170507)
Date: Thu, 15 Jun 2017 17:45:15 +0000
Message-ID: <26603.c308817258@nixpkgs.nixlore.dev>
In-Reply-To: <26603@nixpkgs.nixlore.dev>
References: <26603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26603#issuecomment-308817258
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err the cross compilation stuff in head needs a lot of revamp too. I have a yet-to-be-made PR for that, but it relies on other PRs that still need to be fixed.

So yeah, while it's fine to mimick some stuff from ghcHEAD, I'll end up rewriting it all anyways.

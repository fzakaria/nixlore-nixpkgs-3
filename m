From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Use 8.2.2 binary for boot, no parallel builds on aarch64.
Date: Sat, 18 Aug 2018 20:26:59 +0000
Message-ID: <45313.c414084330@nixpkgs.nixlore.dev>
In-Reply-To: <45313@nixpkgs.nixlore.dev>
References: <45313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45313#issuecomment-414084330
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, someone beat me to it; sorry for missing that.

I agree that `buildPlatform.isAarch64` is more correct, I'll change to that.

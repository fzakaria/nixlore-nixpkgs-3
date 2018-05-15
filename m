From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6 -> 1.8.6-20180501-git, switch to fetchFromGitHub
Date: Tue, 15 May 2018 15:27:10 +0000
Message-ID: <40415.c389208876@nixpkgs.nixlore.dev>
In-Reply-To: <40415@nixpkgs.nixlore.dev>
References: <40415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40415#issuecomment-389208876
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meta.broken = stdenv.hostPlatform.isAarch64;

Added.

> And anyways, there's no good reason it *shouldn't* work on that platform, right :)

Maybe, maybe not. But it is not a maintainer's problem that it (`libgcroots`) doesn't build on aarch64.

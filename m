From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Wed, 13 Dec 2017 15:49:32 +0000
Message-ID: <32552.c351431838@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#issuecomment-351431838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Ah ok. Looks like you got all that then? Thanks! I still feel like `set -u` is a generally good idea, but yes it has been more work than I thought.

2. hmm `set N` where `N > $#` should make a failing exit status per `help shift`. How come that doesn't break the loop?

3. I'll check those out.

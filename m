From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: enable compiling with musl
Date: Sun, 27 Oct 2019 02:07:53 +0000
Message-ID: <71577.c546655093@nixpkgs.nixlore.dev>
In-Reply-To: <71577@nixpkgs.nixlore.dev>
References: <71577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71577#issuecomment-546655093
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Good catch.

This PR just depends on these other three PRs, which need to be merged in before this can be rebased on `master` and merged in:

https://github.com/NixOS/nixpkgs/pull/71577#issuecomment-544674627

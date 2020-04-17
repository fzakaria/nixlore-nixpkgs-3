From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: use --enable-useprefix configure flag.
Date: Fri, 17 Apr 2020 11:06:48 +0000
Message-ID: <85385.c615186028@nixpkgs.nixlore.dev>
In-Reply-To: <85385@nixpkgs.nixlore.dev>
References: <85385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85385#issuecomment-615186028
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I told @NinjaTrappeur on Discourse, I tested the change in this pull request in my local checkout of Nixpkgs and it fixed the problems I had with Racket finding docs.

For the reference, the call `(help map)` with Racket from `master` cannot find the docs, even though they are installed. This PR fixes it.

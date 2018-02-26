From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv, bash: fixing info pages and stuff
Date: Mon, 26 Feb 2018 17:11:19 +0000
Message-ID: <35071.c368575482@nixpkgs.nixlore.dev>
In-Reply-To: <35071@nixpkgs.nixlore.dev>
References: <35071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35071#issuecomment-368575482
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thanks so much!! Having this consistent naming is very useful, not least because the crazy double-building you've found. Agreed that since these are existing bugs, there's no reason to fix them now in this PR.

[Also I have some ideas for *dramatically* simplifying our bootstrapping with the cross infra developed over the last year I've been waiting to present. My instinct is to fix the rebuilds with that.]

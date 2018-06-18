From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 17:35:57 +0000
Message-ID: <42134.r129663514@nixpkgs.nixlore.dev>
In-Reply-To: <42134@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#pullrequestreview-129663514
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice! Another thing I'm unsure about is `network.target` vs `network-online.target`. I'd think that most services would require `network-online.target`, but there are vastly more services actually using `network.target`. I suspect that's just because of confusion regarding those two, `network-online.target` seems to be the right one here.

One last thing to change and then this is looking good to me :)

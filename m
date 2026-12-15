From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.9.7 -> 1.9.8
Date: Tue, 15 Dec 2026 20:04:40 +0000
Message-ID: <602870.r6359189140@nixpkgs.nixlore.dev>
In-Reply-To: <602870@nixpkgs.nixlore.dev>
References: <602870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602870#pullrequestreview-6359189140
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215200440.HlmS4OhLLq-UhpVqf3hcpRqkwo2hkyXeRaCSzkCZ4Ew@z>

Approved.

seems fine. skimming the diff, no apparent breaking changes. changelog looks good, lots of security things. rebased onto staging-next (since the head of this pr is missing some changes that were on staging), built `libgit2` on all three major platforms and `libgit2.tests` on x86_64-linux just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

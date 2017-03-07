From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: Make verbose logging deactivatable.
Date: Tue, 07 Mar 2017 21:12:45 +0000
Message-ID: <23559.c284860791@nixpkgs.nixlore.dev>
In-Reply-To: <23559@nixpkgs.nixlore.dev>
References: <23559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23559#issuecomment-284860791
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose to rebase this into master in commit 0bd211d84f66975380c35386b7b19a69d1beff44.

While I agree with changing the default verbosity I thought it through and I think @sargon has a fair point in not changing the default as part of this PR. Especially if it makes this PR start to languish in PR purgatory. If anybody feels strongly about changing the default then feel free to open an issue, assign it to me, and I'll sort out less verbose defaults.

Many thanks for your contribution @sargon!

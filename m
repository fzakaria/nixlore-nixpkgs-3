From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Thu, 12 Jul 2018 04:48:11 +0000
Message-ID: <43281.c404388213@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-404388213
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news for Sage tests, but Sage is still a non-negligible rebuild per se, and then it is not the only one.

As for workflow — some structural differences mean that many tradeoffs between using tooling and spending human attention become unaffodable to us, and handling Nixpkgs PRs en masse is a burn out risk when spending too much of  human attention.

But of course, there are a lot of good ideas that do not require making extra decisions or ensuring that nobody forgets about a PR.

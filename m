From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 13:57:13 +0000
Message-ID: <54466.r195013537@nixpkgs.nixlore.dev>
In-Reply-To: <54466@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#pullrequestreview-195013537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Also the aio libraries are missing tests, maybe they are not included in the Pypi package

Yes, the tests/ directory is missing in both tarballs. Please add `doCheck = false` and a comment with the reason.

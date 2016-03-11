From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WINE configuration?
Date: Fri, 11 Mar 2016 16:31:54 +0000
Message-ID: <10165.c195440297@nixpkgs.nixlore.dev>
In-Reply-To: <10165@nixpkgs.nixlore.dev>
References: <10165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10165#issuecomment-195440297
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of that controversy, wow. Regardless, I see no issue with adding the infrastructure to declaratively create wine prefixes, as opposed to packaging of proprietary software with that infrastructure.

A good start would to make a branch with those rejected PRs, refactor out some common boilerplate, and get that merged but not the rejected packages.

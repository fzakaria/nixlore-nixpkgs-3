From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Fri, 01 Jan 2027 11:56:42 +0000
Message-ID: <584013.c8280445648@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#issuecomment-8280445648
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101115642.qjwUCkX2ZRcC2OJyqQ1DpCsoWJpEmCHA4A9bFQTTGwY@z>

Neither of us are committers. One can merge specific PRs as a non-committer maintainer thorough the @NixOS/nixpkgs-merge-bot when the PR is made by @r-ryantm, or when it is created or approved by another committer. But if that is not the case (as in this case), we cannot merge ourselves. We will have to wait for a committer to check the PR for themselves and merge the PR. Now that the PR is approved by a maintainer, someone will come check it out. If it takes too long, we can ask for help in channels on Matrix or Discourse specifically made for this.

Maintainer means we are responsible for maintaining the package (updating, resolving issues etc.), but to lessen the risk of supply chain attacks, merging is left to the committers in most cases. 

PS: The checklist in the PR body is wrong. It should be the default checklist: https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md.

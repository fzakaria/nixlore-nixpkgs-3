From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 30 Dec 2026 13:25:55 +0000
Message-ID: <508733.c8222347261@nixpkgs.nixlore.dev>
In-Reply-To: <508733@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#issuecomment-8222347261
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132555.cGowiZxo6FNHqQKpo5FRGwNzAl_N1jG9eFuxmdKp1cQ@z>

@teken Since upstream released 1.7.0, you should probably update this PR to the new release.

If you don't know how (you probably do, but let me say nonetheless): on the git side it boils down to committing the changes to your branch, running `git rebase -i master` to squash the two commits into one, and then `git push -f`; on the github side, you'll have to update the PR title.

As for when this is gonna be merged... I'm not a committer, so I wouldn't know :)

On matrix there's a "PR review requests" (or similarly named) channel; I often end up begging for someone to look at my PRs there. Sometimes people will look at them, some other times not.

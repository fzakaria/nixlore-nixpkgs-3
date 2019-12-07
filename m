From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sat, 07 Dec 2019 10:21:44 +0000
Message-ID: <74767.r328549970@nixpkgs.nixlore.dev>
In-Reply-To: <74767@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#pullrequestreview-328549970
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When you think the PR is mergeable, please squash the commit history into two commits (one adding yourself as a maintainer, one adding the package).

There is no need to maintain commit history within a PR. Commits should be logical units that could be useful in the future, e.g. for a revert, a bisect, a cherry-pick. For example it might make sense to revert the package addition without also reverting your addition to the maintainers list. But there is no reason to keep fixup commits like "twinkle: fix description".

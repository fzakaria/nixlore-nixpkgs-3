From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.8.7 -> 1.8.8
Date: Mon, 27 Apr 2020 20:37:08 +0000
Message-ID: <85485.c620220516@nixpkgs.nixlore.dev>
In-Reply-To: <85485@nixpkgs.nixlore.dev>
References: <85485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85485#issuecomment-620220516
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Ah, no I've never reflected on it. I just use the quickest and cleanest way I've found to review and merge single commit PRs into master. I use [git-hub](https://github.com/sociomantic-tsunami/git-hub) for it so it's also possible to avoid the github site. I don't know why git-hub is marking the PRs as closed instead of merged, perhaps it due to some limitation of the github API?

I think I tried the squash and merge button once but it was a bit clunky to fix the commit message in a browser text box without having access to the magit commit message edit mode. Maybe the rebase and merge won't have that problem, but I do often make some final edits of the commit message when I merge. Of course, both methods will cause the final commit to be unsigned, which I think is a pity.

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: caution against updates to unstable versions
Date: Fri, 15 Dec 2017 14:37:02 +0000
Message-ID: <32684.c352020969@nixpkgs.nixlore.dev>
In-Reply-To: <32684@nixpkgs.nixlore.dev>
References: <32684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32684#issuecomment-352020969
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please prefer to (1) merge the PR on GitHub, or else (2) rebase the whole PR onto the target branch before merging it on GitHub, or else (3) include the PR number in the commit message, because otherwise it is difficult to find the PR that introduced an interesting commit when you need additional context or want to discuss the change, GitHub UI does not display it as merged, the branch is not deleted when you delete all your merged branches. ([git-whence](https://github.com/grosser/git-whence) makes it simple to find the PR of any merged commit.) Your effort to keep the history linear is dwarfed by merges of unrebased PRs and does not benefit any workflow that I know of.

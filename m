From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Updating and adding all dependencies of future openstack sdk modules pull request
Date: Wed, 12 Sep 2018 12:46:13 +0000
Message-ID: <46531.c420634776@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531#issuecomment-420634776
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this require me to pull request to a different branch? 

Yes, to the `staging` branch. But you can modify this existing PR in two steps: 

1. modify the PR's base branch to `staging` using the Edit button next to PR title. (after this, the PR may temporarily show lots of unwanted commits, but these disappear after step 2).
2. `git rebase` your local branch on `staging` and force-push to github

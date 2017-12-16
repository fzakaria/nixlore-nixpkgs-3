From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: caution against updates to unstable versions
Date: Sat, 16 Dec 2017 10:35:12 +0000
Message-ID: <32684.c352175108@nixpkgs.nixlore.dev>
In-Reply-To: <32684@nixpkgs.nixlore.dev>
References: <32684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32684#issuecomment-352175108
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if commits contained the complete context at the time they were made, they would tell nothing about what was discussed and became known after they were made.

For discussion on the final commit (afterwards), you can comment directly on the commit object in github: ```https://github.com/NixOS/nixpkgs/commit/COMMIT_ID```.

If you want to lookup the PR to see the pre-commit discussion, type the commit id in the PR search field. (Assuming the committer posted the final commit id into the PR.)

>> If needing access to the PR to understand why a commit is made, something is wrong

> Having access to the PR is useful for other reasons. Apart from being the best place for review, it tells what options were considered and what were not, who is interested or knowledgeable in the subject, etc.

For big PRs, yes. For small/trivial PRs, I personally don't think the merge commit adds much value. (One merge commit for one (real) commit is noise to me.)

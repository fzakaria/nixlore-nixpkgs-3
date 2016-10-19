From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Port to stable
Date: Wed, 19 Oct 2016 16:00:44 +0000
Message-ID: <19694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19694
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We apply the label `Port to stable` if we want a PR to be merged into `master` as well as the latest release branch.

Maybe it is my git foo that is weak here but could somebody describe how you guys do that? GitHub seems to have no support for something like this in the web interface, so I assume there is a set of `git` commands to make this happen.
I have tried creating a second PR against the release branch but that would be a disaster as it merges everything from master, not just the PR's original commit.

And while we're at it: Should we create some sort of documentation for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19694

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to ease/improve PR reviewing process
Date: Fri, 20 Nov 2015 11:52:32 +0000
Message-ID: <11166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11166
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had an openspace at NixCon about how to make more people participate in PR reviewal process and how to make it easier.

Here are my quick notes:
- [ ] hydra spams users, could we rather send one email per revaluation?
- [ ] automatic tagging would be hard, but it's doable for things like `nixos` tag for everything that touches `nixos/`
- [ ] improve travis with a wrapper to hide output, but output dots and print last
  1000 lines on failure (or upload to S3)
- [ ] automatic linter for new pull requests
- [ ] tagging issues/prs helps, how can we give it to anonymous?
- [ ] encourage people to review PRs even without commit access, as it's good
  feedback
- [ ] encourage use of nox-review
- [x] tag people that touched that file last time #11160
- [ ] gather statistics what are the most common rotting PRs
- [ ] feature freeze time window for NixOS, purge old issues when NixOS release is not supported anymore
- [x] activate darwin for travis-ci
- [ ] monthly online gathering of PR cleaning
- [ ] use the time at sprints to encourage people to spend an hour reviewing their
  PR and 10 others

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11166

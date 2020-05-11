From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: coverage: 4.5.4 -> 5.1
Date: Mon, 11 May 2020 21:24:36 +0000
Message-ID: <87430.r409542180@nixpkgs.nixlore.dev>
In-Reply-To: <87430@nixpkgs.nixlore.dev>
References: <87430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87430#pullrequestreview-409542180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this change causes over 500 rebuilds, do you mind targeting the staging branch

```
git rebase --onto=origin/staging HEAD~1
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch

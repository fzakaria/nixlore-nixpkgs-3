From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiberty: use pname
Date: Thu, 07 May 2020 18:18:00 +0000
Message-ID: <87164.c625418062@nixpkgs.nixlore.dev>
In-Reply-To: <87164@nixpkgs.nixlore.dev>
References: <87164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87164#issuecomment-625418062
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this change causes over 500 rebuilds, do you mind targeting the staging branch

```
git rebase --onto=staging HEAD~1
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch

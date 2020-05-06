From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python: Pygments: 2.5.2 -> 2.6.1
Date: Wed, 06 May 2020 20:32:59 +0000
Message-ID: <87067.c624875370@nixpkgs.nixlore.dev>
In-Reply-To: <87067@nixpkgs.nixlore.dev>
References: <87067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87067#issuecomment-624875370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not entirely sure this causes so many rebuilds, but since it's over 500, do you mind targeting the `staging` branch

```
git rebase --onto=staging HEAD~1
git push .. ... --force
```

then change the base branch in the github PR from `master` -> `staging`

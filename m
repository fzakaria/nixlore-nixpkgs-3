From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bemenu: 0.1.0 -> 0.3.0
Date: Wed, 01 Jan 2020 02:24:32 +0000
Message-ID: <76676.c570014991@nixpkgs.nixlore.dev>
In-Reply-To: <76676@nixpkgs.nixlore.dev>
References: <76676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76676#issuecomment-570014991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate for PR authors to squash the commits themselves because:
- If the change doesn't make sense as a single commit, the GitHub squash button can't be used
- It maintains the original SHA1 and signature of the PR author
- It requires people to learn how to interactively `git rebase` and how to [name their commits](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes)

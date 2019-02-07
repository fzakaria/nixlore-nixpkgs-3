From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Concourse
Date: Thu, 07 Feb 2019 15:25:02 +0000
Message-ID: <53691.c461467759@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691#issuecomment-461467759
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the problem is. In any case you should clean up the commits in this PR. This means:
- One commit for adding yourself as a maintainer
- A single commit for every package added
- A single commit for every NixOS module added
- Get rid of all merges, you should always rebase instead
- Format your commit message according to the [Contribution Guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes), also linked to from the PR template.

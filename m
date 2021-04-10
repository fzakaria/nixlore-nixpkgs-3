From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Sat, 10 Apr 2021 12:03:33 +0000
Message-ID: <67684.c817126037@nixpkgs.nixlore.dev>
In-Reply-To: <67684@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#issuecomment-817126037
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs use merge commits rather than squashed commits. The commit message written on merging is for the merge commit, not individual commits.

Understood. Why is it done this way if squashing is required anyway? Can't it be decided on a per-PR basis?

Regarding other requirements I'm sorry, my bad. Reread the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches) and found the required actions. Not sure they were there when I authored the PR first. I think some of the necessary steps should be lifted to `CONTRIBUTING.md` so they are harder to miss.

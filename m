From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Fri, 08 May 2020 09:00:29 +0000
Message-ID: <85522.c625716684@nixpkgs.nixlore.dev>
In-Reply-To: <85522@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#issuecomment-625716684
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would attempt to meet the requested changes if the target was clearer. Simply saying to break up the PR doesn't tell me what would make the PR acceptable.

- Please don't submit cosmetic white-space changes at the same time as a functional change.
- Please don't include your test scripts in a PR that's supposed to update the biodata package set.
- Please don't submit changes in name scoping (by adding or removing 'with xyz;' statements) at the same time as functional changes.
- Please don't change which packages are included in the build environment by default at the same time together with other functional changes.

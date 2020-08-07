From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbruch: Init at 20.04.3
Date: Fri, 07 Aug 2020 15:29:05 +0000
Message-ID: <79053.r463405158@nixpkgs.nixlore.dev>
In-Reply-To: <79053@nixpkgs.nixlore.dev>
References: <79053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79053#pullrequestreview-463405158
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please:

1. Fix the commit message to follow the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).
1. Update the commit message to reflect the version of `kbruch` in `master`.
1. Import `kbruch` into the top-level package set. Look for the line that begins `inherit (kdeApplications)`.

I tried to fix these minor issues myself, but you did not give maintainers permission to push to your pull request branch.

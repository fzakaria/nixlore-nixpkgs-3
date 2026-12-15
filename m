From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: allow uuid to be null
Date: Tue, 15 Dec 2026 22:55:16 +0000
Message-ID: <602985.r6361718324@nixpkgs.nixlore.dev>
In-Reply-To: <602985@nixpkgs.nixlore.dev>
References: <602985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602985#pullrequestreview-6361718324
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215225516.3Vd_Ok-hy-ROf5CNAWmEOHCDLacYI_hVCYBAjCtuZm4@z>

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-26.11` or `master`) instead.

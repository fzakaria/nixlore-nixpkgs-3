From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.55.0.141 -> 8.56.0.103
Date: Thu, 23 Apr 2020 17:07:02 +0000
Message-ID: <85854.c618522060@nixpkgs.nixlore.dev>
In-Reply-To: <85854@nixpkgs.nixlore.dev>
References: <85854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85854#issuecomment-618522060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When backporting changes, please follow https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.

Namely, you should be doing `git cherry-pick -x <rev>` from a commit that has already landed in master. If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build

also, you should be targeting `release-20.03`

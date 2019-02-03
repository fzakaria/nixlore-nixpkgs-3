From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 17:15:22 +0000
Message-ID: <54996.r199395612@nixpkgs.nixlore.dev>
In-Reply-To: <54996@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#pullrequestreview-199395612
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to my comments, you need to split this PR into three commits in this order:
- One for adding yourself as a maintainer
- One for adding the package
- And one for adding the NixOS module

And format your commit message according to the [Contribution Guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes), also linked to from the PR template.

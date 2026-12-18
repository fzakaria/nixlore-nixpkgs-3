From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] perlPackages.cgi: 4.59 -> 5.02
Date: Fri, 18 Dec 2026 10:49:26 +0000
Message-ID: <602212.r6409089516@nixpkgs.nixlore.dev>
In-Reply-To: <602212@nixpkgs.nixlore.dev>
References: <602212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602212#pullrequestreview-6409089516
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of the release branch and built some of the deps. Looks good.
Some of the potentially problematic changes are part of security fixes so moving to merge.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package perlPackages.WWWMechanize --package git --package sympa --package perlPackages.TestWWWMechanizeCGI --package glpi-agent --package imapsync --package perlPackages.CGIFast --package perlPackages.CGIEmulatePSGI --package smokeping --package perlPackages.TemplateToolkit --package perlPackages.CGICompile --package perlPackages.CGI --package perlPackages.HTMLMason --additional-package nixosTests.smokeping --additional-package nixosTests.sympa`
Commit: `9881f03731796d9e558af56284dc2135d561a22d`

---
### `aarch64-linux`

  ✅ 2 tests built:

- nixosTests.smokeping
- nixosTests.sympa

  ✅ 13 packages built:

- git
- glpi-agent
- imapsync
- perlPackages.CGI
- perlPackages.CGICompile
- perlPackages.CGIEmulatePSGI
- perlPackages.CGIFast
- perlPackages.HTMLMason
- perlPackages.TemplateToolkit
- perlPackages.TestWWWMechanizeCGI
- perlPackages.WWWMechanize
- smokeping
- sympa

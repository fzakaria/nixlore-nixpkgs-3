From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.11] perlPackages.cgi: 4.59 -> 5.02
Date: Fri, 18 Dec 2026 08:51:29 +0000
Message-ID: <602213.r6407486068@nixpkgs.nixlore.dev>
In-Reply-To: <602213@nixpkgs.nixlore.dev>
References: <602213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602213#pullrequestreview-6407486068
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuild a few key dependencies, looks fine.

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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>

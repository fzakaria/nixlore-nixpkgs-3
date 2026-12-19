From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: enable strictDeps by default
Date: Sat, 19 Dec 2026 19:01:36 +0000
Message-ID: <511230.c7872945884@nixpkgs.nixlore.dev>
In-Reply-To: <511230@nixpkgs.nixlore.dev>
References: <511230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511230#issuecomment-7872945884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Triggered a hydra evaluation for haskell-updates right before and right after merging this, so we should be able to easily see which regressions this PR caused.

I fixed the new failures in https://github.com/NixOS/nixpkgs/pull/591265/changes/6de84c6b7e95878d4f775a9fbb2e50c3d8a0d93b - all the remaining build failures on hydra seemed to be flaky tests.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage Nightly 2026-09-13 -> Nightly 2026-12-18
Date: Wed, 23 Dec 2026 20:32:50 +0000
Message-ID: <591265.c8007832080@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265#issuecomment-8007832080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how that would interact with marking packages as broken. First guess: We could probably just mark everything broken that reaches `master` and doesn't build by then.

I started by marking the packages that are currently failing to build on the stable branch and master as broken in #606601 and https://github.com/NixOS/nixpkgs/pull/606578. Once the PR to master is merged and its changes have propagated back in here, we can actually create a report to say which packages this cycle broke. Once we have that report, I intend to merge this PR and proceed with notifying the relevant maintainers.
